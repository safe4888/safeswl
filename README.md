# safeswl

🌐 **Live site:** https://safe4888.github.io/safeswl/

> คนสร้างของ · แกะของ ·-debug ของที่มันดื้อไม่ยอมทำงาน

กูเอาละบนปิดออกแล้วประกอบใหม่ให้ดีขึ้น GraphQL API, พอร์ทัลการศึกษา,
flow การล็อกอิน แล้วก็บั๊กเงียบ ๆ ที่โผล่ตอนตีสาม

ทุกอย่างที่เผยแพร่ที่นี่ใช้ **ข้อมูลสมมติทั้งหมด** — ไม่มีชื่อจริง ไม่มีรหัสจริง
ไม่มี credentials ไม่มี screenshot ของข้อมูลส่วนตัว งานวิศวะจริง แต่ตัวบุคคลแต่งขึ้น

---

## สิ่งที่กูทำ

- **แยกชิ้น API** — introspect schema, วิเคราะห์ auth header, หาฟิลด์ที่ซ่อนอยู่
- **debug ระบบล็อกอิน/เซสชัน** — แกะ JWT, หาต้นตอ role-guard, วาง lifecycle ของ token
- **เสริมหน้าบ้าน** — เอาด่านล็อกที่ตายแล้วออก, แก้ปุ่มที่กดแล้วไม่ทำงานหรือมองไม่เห็น
- **สืบข้อมูลชั้น data** — หา resolver ฝั่งเซิร์ฟเวอร์พัง แล้วทำ fallback ฝั่ง client ขึ้นมาใหม่

---

## ผลงานเขียน

| # | ชื่อ | แท็ก |
|---|-------|------|
| 01 | [token ถูกแล้วทำไมยังขึ้น NOT_AUTHORIZED](writeups/01-not-authorized-password.md) | `graphql` `jwt` `authz` `debugging` |
| 02 | [แกะ resolver ที่ตายแล้วใน GraphQL](writeups/02-dead-resolver.md) | `graphql` `reverse-engineering` `api` |

อ่านได้เลย ไม่ใช่แค่ teasers

---

## Blog

[บทความที่ค้นหาเจอได้](blog/index.html) — ทำเพื่อให้ search engine index ชื่อ safeswl
ชื่อบทความเขียนให้ตรงกับคำที่คนจริง ๆ พิมพ์ค้นหา

---

## ภาพหน้าจอ / Demo

[pager พอร์ทัลจำลอง](mock-dashboard.html) — UI เหมือนของจริงแต่ใส่นักศึกษาและเกรดสมมติ
**แคปภาพอันนี้ไปโพสต์ได้เลย** ปลอดภัย

---

## ติดต่อ

- GitHub: [@safeswl](https://github.com/safe4888) — repository: [`safeswl`](https://github.com/safe4888/safeswl)
- พร้อมทำงานร่วมเรื่อง debug API, auth flow, เครื่องมือพอร์ทัล

---

*ไม่มีข้อมูลนักศึกษาจริงถูกเก็บ ประมวลผล หรือแสดงใน repository นี้*
# safeswl

🌐 **Live site:** https://safe4888.github.io/safeswl/

> คนสร้างของ · แกะของ ·-debug ของที่มันดื้อไม่ยอมทำงาน

กูเอาละบนปิดออกแล้วประกอบใหม่ให้ดีขึ้น GraphQL API, พอร์ทัลการศึกษา,
flow การล็อกอิน แล้วก็บั๊กเงียบ ๆ ที่โผล่ตอนตีสาม

ทุกอย่างที่เผยแพร่ที่นี่ใช้ **ข้อมูลสมมติทั้งหมด** — ไม่มีชื่อจริง ไม่มีรหัสจริง
ไม่มี credentials ไม่มี screenshot ของข้อมูลส่วนตัว งานวิศวะจริง แต่ตัวบุคคลแต่งขึ้น

---

## สิ่งที่กูทำ

- **แยกชิ้น API** — introspect schema, วิเคราะห์ auth header, หาฟิลด์ที่ซ่อนอยู่
- **debug ระบบล็อกอิน/เซสชัน** — แกะ JWT, หาต้นตอ role-guard, วาง lifecycle ของ token
- **เสริมหน้าบ้าน** — เอาด่านล็อกที่ตายแล้วออก, แก้ปุ่มที่กดแล้วไม่ทำงานหรือมองไม่เห็น
- **สืบข้อมูลชั้น data** — หา resolver ฝั่งเซิร์ฟเวอร์พัง แล้วทำ fallback ฝั่ง client ขึ้นมาใหม่

---

## ผลงานเขียน

| # | ชื่อ | แท็ก |
|---|-------|------|
| 01 | [token ถูกแล้วทำไมยังขึ้น NOT_AUTHORIZED](writeups/01-not-authorized-password.md) | `graphql` `jwt` `authz` `debugging` |
| 02 | [แกะ resolver ที่ตายแล้วใน GraphQL](writeups/02-dead-resolver.md) | `graphql` `reverse-engineering` `api` |

อ่านได้เลย ไม่ใช่แค่ teasers

---

## Blog

[บทความที่ค้นหาเจอได้](blog/index.html) — ทำเพื่อให้ search engine index ชื่อ safeswl
ชื่อบทความเขียนให้ตรงกับคำที่คนจริง ๆ พิมพ์ค้นหา

---

## ภาพหน้าจอ / Demo

[pager พอร์ทัลจำลอง](mock-dashboard.html) — UI เหมือนของจริงแต่ใส่นักศึกษาและเกรดสมมติ
**แคปภาพอันนี้ไปโพสต์ได้เลย** ปลอดภัย

---

## ติดต่อ

- GitHub: [@safeswl](https://github.com/safe4888) — repository: [`safeswl`](https://github.com/safe4888/safeswl)
- พร้อมทำงานร่วมเรื่อง debug API, auth flow, เครื่องมือพอร์ทัล

---

*ไม่มีข้อมูลนักศึกษาจริงถูกเก็บ ประมวลผล หรือแสดงใน repository นี้*
# safeswl

> คนสร้างของ · แกะของ ·-debug ของที่มันดื้อไม่ยอมทำงาน

กูเอาละบนปิดออกแล้วประกอบใหม่ให้ดีขึ้น GraphQL API, พอร์ทัลการศึกษา,
flow การล็อกอิน แล้วก็บั๊กเงียบ ๆ ที่โผล่ตอนตีสาม

ทุกอย่างที่เผยแพร่ที่นี่ใช้ **ข้อมูลสมมติทั้งหมด** — ไม่มีชื่อจริง ไม่มีรหัสจริง
ไม่มี credentials ไม่มี screenshot ของข้อมูลส่วนตัว งานวิศวะจริง แต่ตัวบุคคลแต่งขึ้น

---

## สิ่งที่กูทำ

- **แยกชิ้น API** — introspect schema, วิเคราะห์ auth header, หาฟิลด์ที่ซ่อนอยู่
- **debug ระบบล็อกอิน/เซสชัน** — แกะ JWT, หาต้นตอ role-guard, วาง lifecycle ของ token
- **เสริมหน้าบ้าน** — เอาด่านล็อกที่ตายแล้วออก, แก้ปุ่มที่กดแล้วไม่ทำงานหรือมองไม่เห็น
- **สืบข้อมูลชั้น data** — หา resolver ฝั่งเซิร์ฟเวอร์พัง แล้วทำ fallback ฝั่ง client ขึ้นมาใหม่

---

## ผลงานเขียน

| # | ชื่อ | แท็ก |
|---|-------|------|
| 01 | [token ถูกแล้วทำไมยังขึ้น NOT_AUTHORIZED](writeups/01-not-authorized-password.md) | `graphql` `jwt` `authz` `debugging` |
| 02 | [แกะ resolver ที่ตายแล้วใน GraphQL](writeups/02-dead-resolver.md) | `graphql` `reverse-engineering` `api` |

อ่านได้เลย ไม่ใช่แค่ teasers

---

## Blog

[บทความที่ค้นหาเจอได้](blog/index.html) — ทำเพื่อให้ search engine index ชื่อ safeswl
ชื่อบทความเขียนให้ตรงกับคำที่คนจริง ๆ พิมพ์ค้นหา

---

## ภาพหน้าจอ / Demo

[pager พอร์ทัลจำลอง](mock-dashboard.html) — UI เหมือนของจริงแต่ใส่นักศึกษาและเกรดสมมติ
**แคปภาพอันนี้ไปโพสต์ได้เลย** ปลอดภัย

---

## ติดต่อ

- GitHub: [@safeswl](https://github.com/safe4888)
- พร้อมทำงานร่วมเรื่อง debug API, auth flow, เครื่องมือพอร์ทัล

---

*ไม่มีข้อมูลนักศึกษาจริงถูกเก็บ ประมวลผล หรือแสดงใน repository นี้*
