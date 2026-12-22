# Group Finance — Android APK (Go core)

ระบบบันทึกรายรับ-รายจ่ายสำหรับกลุ่ม/ชมรม ใช้ Go เป็นแกนประมวลผลและจัดเก็บ JSON ภายในพื้นที่ส่วนตัวของแอปบน Android, UI เป็น HTML ใน Android WebView, ไม่ต้องใช้อินเทอร์เน็ตหลังติดตั้ง

## ความสามารถในรุ่นเริ่มต้น
- Dashboard: เงินยกมา, รายรับสะสม, รายจ่ายสะสม, คงเหลือ, จำนวนรายการ และสรุปเดือนปัจจุบัน
- เพิ่ม/ลบรายการรับ-จ่าย พร้อมวันที่ หมวดหมู่ รายละเอียด และผู้เกี่ยวข้อง
- ตั้งชื่อกลุ่มและยอดเงินยกมา
- ส่งออกรายการเป็น CSV
- เก็บข้อมูลใน `filesDir/group-finance.json` ของแอป

## สถาปัตยกรรม
- `mobile/finance.go`: business logic ภาษา Go (pure standard library)
- `app/`: Android wrapper (Kotlin + WebView) และหน้าจอภาษาไทย
- Go API ถูกนำเข้าเป็น Android AAR ด้วย gomobile

## สิ่งที่ต้องติดตั้งเพื่อ build APK
1. Android Studio พร้อม Android SDK Platform 35 และ Build Tools
2. JDK 17 หรือ 21, Go 1.23+
3. ติดตั้ง gomobile: `go install golang.org/x/mobile/cmd/gomobile@latest`
4. ตั้งค่า PATH ให้มี `$HOME/go/bin` และตั้ง `ANDROID_HOME` ให้ชี้ Android SDK

## สร้าง AAR จาก Go
จากโฟลเดอร์โปรเจกต์:

```bash
gomobile init
gomobile bind -target=android -androidapi 23 -javapkg th.groupfinance.finance -o app/libs/finance.aar ./mobile
```

จากนั้นเพิ่มใน `app/build.gradle` ภายใน `dependencies`:

```gradle
dependencies { implementation files('libs/finance.aar') }
```

เปิดโปรเจกต์นี้ด้วย Android Studio แล้ว Sync Gradle จากนั้น Build > Build Bundle(s) / APK(s) > Build APK(s)

> หมายเหตุ: ชื่อ package/class ที่ gomobile สร้างอาจต่างกันตามเวอร์ชัน gomobile; หาก Android Studio แจ้ง unresolved reference ที่ `Finance` ให้ตรวจ package ที่ gomobile สร้างใน AAR แล้วแก้ import ใน `MainActivity.kt` ให้ตรงกับคลาสที่สร้างจริง

## ข้อควรทราบ
- ข้อมูลอยู่ในเครื่องนี้ ไม่ได้ซิงก์ข้ามอุปกรณ์หรือแชร์แบบเรียลไทม์
- การถอนการติดตั้งแอปจะลบข้อมูลในพื้นที่ส่วนตัวของแอป ควรส่งออก CSV หรือสำรองไฟล์ก่อน
- CSV เป็นไฟล์ UTF-8 พร้อม BOM เพื่อรองรับ Excel ภาษาไทย
