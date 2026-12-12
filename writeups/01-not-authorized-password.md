# token ถูกแล้วทำไมยังขึ้น `NOT_AUTHORIZED`

**แท็ก:** `graphql` `jwt` `authorization` `debugging` `root-cause`

> ตัวเลข ID token และชื่อทั้งหมดด้านล่างเป็นของสมมติ วิธีสืบและกลุ่มอาการจริง
> นำไปลองกับ GraphQL auth flow อื่นได้เลย

## อาการ

เรียก mutation เปลี่ยนรหัสผ่านแล้วได้ `NOT_AUTHORIZED` ทั้งที่:

- ถอดรหัส JWT ดูแล้ว **ยังไม่หมดอายุ**,
- token อันเดียวกันเรียก query อ่านโปรไฟล์ผ่าน,
- ใน `where` ก็ใส่ user ถูกต้อง

token ปกติ แต่ mutation ปฏิเสธอยู่ดี

## ความเข้าใจที่ผิด

ความคิดแรก: "token เสีย — รีเฟรชใหม่"

ตัดทิ้งเร็วมาก:

```text
decoded JWT exp  -> อยู่ในอนาคต
profile query    -> HTTP 200 ได้ข้อมูล
expired-token probe -> "TokenExpiredError: jwt expired" (คนละ error แน่นอน)
```

`NOT_AUTHORIZED` **คนละคลาส** กับ `jwt expired` ถ้าเซิร์ฟเวอร์ปฏิเสธ token
มันจะบอกตรง ๆ ไม่ใช่มาขึ้นข้อความนี้

## ต้นตอ

มีสองชั้นที่ถูกสับสนกัน:

1. **authentication** — "มึงคือใคร?" → JWT ตอบอยู่ ผ่าน
2. **authorization** — "มึงมีสิทธิ์ทำอันนี้เฉย ๆไหม?" → **role guard** เป็นคนตอบ

mutation เปลี่ยนรหัสผ่านถูกส่งผ่าน role guard ที่คาดหวัง role
`TEACHER` / `TEACHER_INVITE` แต่ token ที่ถืออยู่เป็น `ADMIN`
ตัวตนถูกต้อง แต่ role ไม่พอสำหรับ path นี้

การจะเจอต้องอ่านผิว API ไม่ใช่ไปจ้อง token:

```text
mutations on Platform: TEACHER   -> 163
mutations on Platform: ADMIN     -> 163
password mutation: updateUserPassword(data, where)
   where = CustomUserWhereUniqueInput   (เป็นแค่ตัวระบุตำแหน่ง)
   resolver ใช้ตัวตนจาก JWT, ไม่ใช่จาก `where`
```

ดังนั้นเปลี่ยน `id` ใน `where` ไม่มีผลต่อการอนุญาตเลย — resolver ใช้ตัวตน
จาก JWT เอง นี่คือเหตุผลที่ทฤษฎี "แก้ where clause" ตายทันที

## หลักฐาน

| ทดสอบ | ผล | ความหมาย |
|-------|--------|---------|
| ถอด JWT payload | `role: ADMIN`, `exp` ปกติ | ตัวตนโอเค แต่ role=ADMIN |
| query อ่านโปรไฟล์ | 200 + ข้อมูล | auth layer รับ token แล้ว |
| ลอง token หมดอายุตั้งใจ | `TokenExpiredError: jwt expired` | ยืนยัน NOT_AUTHORIZED ≠ ปัญหา token |
| mutation ด้วย token ADMIN | `NOT_AUTHORIZED` | role guard ปฏิเสธ |
| mutation เดิมด้วย token TEACHER | สำเร็จ | ยืนยันว่า role คือด่าน |

## วิธีแก้ (ฝั่ง client)

อย่ารีเฟรช token ซ้ำ ๆ — จะล้มเหลวเหมือนเดิม ให้ทำแบบนี้:

1. ถอด JWT อ่าน `role` ก่อนเรียก mutation
2. ถ้า role ไม่ใช่ที่ mutation รับ ให้โชว์ error ที่ชัด:
   > "สิทธิ์ไม่พอ — ไม่ใช่ปัญหา token. ต้องใช้บัญชี TEACHER / TEACHER_INVITE"
3. ห้ามโชว์ success ปลอม แยกให้ชัด:
   - **สำเร็จ** — mutation ผ่าน และ login ด้วยรหัสใหม่ผ่าน
   - **เขียนไปบางส่วน** — mutation ผ่าน แต่ keep-alive re-login ล้มเหลว
   - **ถูกปฏิเสธ** — authorization/validation error ไม่มีการเปลี่ยนแปลง

บั๊กย่อยที่ต้องบอก: helper re-login คืน `false` ตอนล้มเหลว แต่ caller กลืน
ไว้ใน `catch` เปล่า ทำให้ UI โชว์ success ทั้งที่รหัสเปลี่ยนแล้วเซสชันตาย
ให้เก็บค่าคืนมาแล้วแตก branching ตรง ๆ

## เช็กลิสต์ทำซ้ำได้

```text
[ ] ถอด JWT จด role + exp
[ ] ยืนยัน exp อยู่ในอนาคต
[ ] เรียก query อ่านด้วย token อันเดียว -> ต้องสำเร็จ
[ ] ลอง token หมดอายุ -> ต้องได้ error คนละข้อความ
[ ] เรียก mutation ด้วย role ปัจจุบัน -> จด error เป๊ะ ๆ
[ ] ลองซ้ำด้วย role ที่รับ -> ยืนยันสำเร็จ
[ ] ตรวจ error mapping แยก authn กับ authz
```

## สรุป

`NOT_AUTHORIZED` บน token ที่ยังใช้ได้ = **authorization** ไม่ใช่ authentication
หยุดรีเฟรช token แล้วไปอ่าน role guard

---

*บทความนี้อธิบายวิธี debugging ค่าที่แสดงทั้งหมดแต่งขึ้นเพื่อประกอบตัวอย่าง*
