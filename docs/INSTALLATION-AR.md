# دليل التثبيت بالعربية

## التثبيت العام (Global)

هذا الخيار يجعل المهارات متاحة في جميع مشاريع Antigravity على حساب Windows الحالي.

1. ثبّت Git إن لم يكن موجوداً.
2. افتح PowerShell.
3. نفّذ الأوامر التالية:

```powershell
git clone https://github.com/ahmadqawasmeh2/antigravity-senior-engineering-skills.git
cd antigravity-senior-engineering-skills
.\scripts\install.ps1 -Scope Global
```

سيتم التثبيت داخل:

```text
%USERPROFILE%\.gemini\config\skills\
```

## التثبيت داخل مشروع واحد

```powershell
.\scripts\install.ps1 -Scope Workspace -WorkspacePath "C:\Projects\MyApp"
```

وسيتم نسخ المهارات إلى:

```text
C:\Projects\MyApp\.agents\skills\
```

## تحديث المهارات

حدّث نسخة المكتبة أولاً:

```powershell
git pull
```

ثم أعد التثبيت مع `-Force`:

```powershell
.\scripts\install.ps1 -Scope Global -Force
```

قبل الاستبدال، ينشئ المثبّت مجلد Backup للمهارات الموجودة بالاسم نفسه.

## إزالة المهارات

```powershell
.\scripts\uninstall.ps1 -Scope Global
```

لن تتم الإزالة إلا بعد كتابة `REMOVE` عند طلب التأكيد.

## التحقق من الظهور

بعد التثبيت، أعد تشغيل Antigravity أو حدّث قائمة Skills من Customizations. يمكن استدعاء المهارات يدوياً، مثلاً:

```text
/laravel-engineering
/code-review
/oracle-engineering
```

## تنبيه

المهارات تقدم تعليمات ومنهجية عمل للوكيل، ولا تضمن خلو الكود من الأخطاء. راجع التغييرات وشغّل الاختبارات قبل الدمج أو النشر، ولا تسمح بتنفيذ تغييرات Production دون مراجعة وموافقة.
