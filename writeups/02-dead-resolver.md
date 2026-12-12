# แกะ resolver ที่ตายแล้วใน GraphQL

**แท็ก:** `graphql` `reverse-engineering` `api` `resolver` `fallback`

> ชื่อ endpoint จำนวน และค่าฟิลด์ทั้งหมดเป็นของสมมติ วิธีสื�นำไปใช้กับ
> GraphQL backend อื่นได้เลย

## อาการ

`findStudent` — query ค้นหาที่显而易见的 — คืน server error ทุกครั้ง:

```json
{ "errors": [{ "message": "ReferenceError: context is not defined" }] }
```

นี่ไม่ใช่ validation error แต่ **resolver พัง** ก่อนจะคืนข้อมูล
ไม่มีอาร์กิวเมนต์ฝั่ง client ที่แก้ `ReferenceError` ฝั่งเซิร์ฟเวอร์ได้

## ขั้นที่ 1 — ยืนยันว่าฝั่งเซิร์ฟเวอร์

เปลี่ยนอาร์กิวเมนต์ เปลี่ยน token เปลี่ยนตัวพิมพ์ ก็ได้ error เดิมทุกครั้ง
`ReferenceError` ที่ชื่อตัวแปรภายในบอกว่า ความผิดอยู่ในโค้ดของ resolver เอง
แตะจาก query shape ไม่ได้ สรุป: หยุดปรับ query แล้วหาทางเล่นข้าง ๆ

## ขั้นที่ 2 — แผนที่ข้อมูลที่จำเป็นจริง ๆ

query พังนี้ป้อนงานอยู่สามอย่าง:

1. รายชื่อนักศึกษาที่ค้นหาได้,
2. status pill ในแต่ละแถว,
3. popup โปรไฟล์

ไม่มีงานไหนจำเป็นต้องใช้ `findStudent` โดยตรง สิ่งที่ต้องการจริงคือ
"พิมพ์ชื่อ/รหัสบางส่วนแล้วได้แถวที่ตรง" — ประกอบขึ้นจาก bulk query ได้

## ขั้นที่ 3 — หาฟิลด์ที่โกหก

bulk query มีฟิลด์ `status` ที่เป็น `null` ทุกแถว ใช้ประโยชน์ไม่ได้
introspect แล้วเจอฟิลด์อื่น `studyStatus` ที่มีค่าจริง:

```text
REGISTRATION_COMPLETE · NONE_REGISTRATION · STUDYING · QUIT · DROP
```

เปลี่ยน `status` → `studyStatus` จากคอลัมน์ขีดกลายเป็น pill สี
บทเรียน: ฟิลด์ไหน null ทั้งคอลัมน์ ให้ introspect หาตัวที่แทนที่มัน

## ขั้นที่ 4 — สร้าง fallback

เพราะ `findStudent` ตาย ต้องจำลองพฤติกรรมมันฝั่ง client:

```text
สำหรับทุกคำค้นบางส่วน:
  ยิง bulk query แบบขนาน (first: 1000 แต่ละอัน)
  รวม + ลบซ้ำ
  กรอง substring ในเครื่อง
```

ห้าความขนานที่ `first: 1000` ได้ชุดข้อมูลครบ การค้นหาเลยเร็วและใช้ได้แม้ offline
หลังโหลดครั้งแรก

## ขั้นที่ 5 — จัดการทางตันอื่น

| Query | พฤติกรรม | วิธีจัด |
|-------|-----------|---------|
| `findStudent` | resolver พัง | เปลี่ยนเป็น bulk-query fallback |
| `enrolls` / `enrollStudents` | คืน `null` ตลอด | ตัดออกจากสายข้อมูล |
| `status` | `null` ตลอด | เปลี่ยนไปใช้ `studyStatus` |
| `summaryAttendances` | คืนแค่ student ข้างใน | query `{ student { studentNumber } }` แล้ว join เอง |

## ขั้นที่ 6 — popup โปรไฟล์พัง

popup โยน `CastError` ตอนเปิดจากแถวที่มีแค่รหัสนักศึกษาแต่ไม่มี internal id
สาเหตุ: โค้ดส่ง `id: { _id: null }` ไปให้ resolver ที่ต้องการ id จริง
วิธีแก้: หา internal id จาก `studentNumber` ในชุดข้อมูลที่โหลดไว้แล้ว **ก่อน**
เปิด popup ไม่ต้อง query เพิ่ม

## ผลลัพธ์

```text
เปลี่ยน query ที่พัง      -> fallback findStudent ใช้ได้
คอลัมน์ status            -> pill สีจาก studyStatus
การค้นหา                  -> เร็ว ครบทั้งชุด
ตัวแก้เกรด               -> โหลดวิชาได้หลังใส่ปีกะหาย
popup โปรไฟล์             -> เปิดได้จากทุกแถว
```

## สรุป

resolver ตายไม่ได้แปลว่าฟีเจอร์ตาย แผนที่ว่าฟีเจอร์ต้องการอะไรจริง ๆ
introspect หาฟิลด์ที่ข้อมูลจริงอยู่ แล้วประกอบ query ที่หายขึ้นใหม่จาก query ที่ยังทำงาน

---

*บทความนี้อธิบายวิธี debugging ทั่วไป ค่าที่แสดงทั้งหมดแต่งขึ้นเพื่อประกอบตัวอย่าง*
