# Changelog — تاریخچهٔ تغییرات

All notable changes to this project are documented here.
همهٔ تغییرهای مهم این پروژه اینجا ثبت می‌شن.

## [2.0.0] — 2026-12-13

### Added / اضافه شد
- Bundled Shabnam and Sahel fonts alongside Vazirmatn and Arad; IRANSans selectable when installed on the system. Switchable from the plugin settings page.
  فونت‌های شبنم و ساحل کنار وزیرمتن و آراد توکار شدن؛ ایران‌سنس هم در صورت نصب روی سیستم قابل انتخابه. تعویض فونت از صفحهٔ تنظیمات افزونه انجام می‌شه.
- Persian translation for Windows toast notifications (title + body).
  ترجمهٔ فارسی نوتیفیکیشن‌های ویندوز (تیتر + متن).
- Runtime translator for hardcoded strings that bypass the language catalog.
  مترجم زمان‌اجرا برای رشته‌های هاردکد که از کاتالوگ زبان رد نمی‌شن.
- Dominant-script direction handling for chat paragraphs that start with an English term but are mostly Persian.
  اصلاح جهت پاراگراف‌های چت که با اصطلاح انگلیسی شروع می‌شن ولی عمدتاً فارسی‌ان.
- Plugin settings page fully localized (the plugin's own menu speaks Persian).
  صفحهٔ تنظیمات خود افزونه کاملاً فارسی شد.

### Fixed / اصلاح شد
- Portal pages (Settings, Market, …) now use the app's native RTL layout while the main menu stays pinned left and the status bar stays pinned right on every page.
  صفحات پورتال (تنظیمات، بازار و…) حالا از چیدمان RTL بومی اپ استفاده می‌کنن، درحالی‌که منوی اصلی در همهٔ صفحات چپ ثابت و نوار وضعیت راست ثابت می‌مونه.
- Switch (on/off) knobs stay inside their track on RTL pages.
  دایرهٔ سوئیچ‌های روشن/خاموش داخل کپسول خودشون می‌مونن.
- Rate-limit and busy-service toasts read as natural Persian.
  توست‌های محدودیت نرخ و شلوغی سرویس به فارسی طبیعی خونده می‌شن.
- Legacy stored `scope` values no longer silently disable the font.
  مقادیر قدیمی ذخیره‌شدهٔ `scope` دیگه فونت رو بی‌صدا غیرفعال نمی‌کنن.

## [1.x]

- Initial Persian language pack, Vazirmatn font application, status-bar chip, and Persian `@` key fix.
  پک زبان فارسی اولیه، اعمال فونت وزیرمتن، چیپ نوار وضعیت و اصلاح کلید @ فارسی.
