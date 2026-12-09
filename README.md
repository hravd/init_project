# Init Project — تمپلیت پروتوتایپ قفل‌شده

تمپلیت استاندارد برای شروع پروژه توسط تیم محصول/فرانت: قیافه و صفحات را در ساختار قفل‌شده می‌بندند، تأیید کارفرما می‌گیرند، و خروجی را برای معماری، دیتابیس، API و دیپلوی نهایی به مهندسی برمی‌گردانند.

**سرور در این فاز:** هیچ (`PROJECT.md` → `server: none`).

## قفل تکنولوژی

حتماً بخوانید:

- [`lock/STACK.lock.md`](lock/STACK.lock.md)
- [`lock/RED_LINES.md`](lock/RED_LINES.md)
- [`AGENTS.md`](AGENTS.md)
- [`GEMINI.md`](GEMINI.md) — برای Google AI Studio / Gemini

استک مجاز UI: **React + Next.js App Router + TypeScript** در `apps/web`.  
استک آینده (قفل، دست نزنید در فاز پروتوتایپ): FastAPI، PostgreSQL، Podman، Nginx مرکزی.

## کلون و شروع فرانت

```bash
git clone https://github.com/hravd/init_project.git my-project
cd my-project/apps/web
npm install
npm run dev
```

مرورگر: `http://127.0.0.1:3000`

صفحهٔ نمونه فرم: `/sample/contact` (فقط mock محلی).

## کار تیم محصول / AI Studio

1. صفحات را در `apps/web/app/` بسازید.
2. هر صفحه را در `packages/contracts/pages.registry.yaml` ثبت کنید.
3. فیلدها را در `packages/contracts/fields.registry.yaml` ثبت کنید.
4. موجودیت‌های استنباط‌شده را در `packages/contracts/entities.registry.yaml` بنویسید.
5. تأیید کارفرما را در `handoff/APPROVAL.md` صفحه به صفحه ثبت کنید.
6. اگر پکیج/تکنولوژی خارج از قفل لازم شد، فقط در `lock/DEVIATIONS.yaml` با `status: proposed` اضافه کنید.
7. قبل از تحویل، [`handoff/CHECKLIST.md`](handoff/CHECKLIST.md) را کامل کنید و این را اجرا کنید:

```bash
bash scripts/check-handoff.sh
```

**منطقهٔ ممنوع:** `apps/api/`، `deploy/`، `scripts/deploy.sh`.

پکیج‌های مجاز UI در `lock/ALLOWED_WEB_PACKAGES.json` است؛ خارج از آن فقط با ثبت در `lock/DEVIATIONS.yaml`.

## تحویل به مهندسی

مهندسی بعد از تأیید:

- از رجیسترها + UI → مدل داده و معماری
- در صورت نیاز گسترش API
- انتخاب سرور و تکمیل `deploy/`
- دیپلوی امن و تست نهایی

`scripts/deploy.sh` تا وقتی سرور bind نشده باشد عمداً `exit 2` می‌دهد.

## ساختار

```text
apps/web/                 # منطقه کار پروتوتایپ
apps/api/                 # stub قفل FastAPI (/health)
packages/contracts/       # رجیستر صفحات / فیلدها / entities
handoff/                  # تأیید کارفرما + چک‌لیست تحویل
lock/                     # قفل استک + خط قرمز + انحراف‌ها
deploy/                   # اسکلت آینده (بدون سرور)
scripts/deploy.sh         # refuse تا bind سرور
```
