# الأصول المطلوب نسخها

انسخ الأصول دي من مشروع الموقع إلى `flutter_app/` بنفس الأسماء بالظبط.
التطبيق بيقرأ الصور من `assets/images/`، ولوجوهات الشركاء من
`assets/brands/<slug>/logo.svg`، ولوجو مصريكو من `assets/logo/logo.svg`.
لو أي أصل ناقص، التطبيق بيعرض بديلًا بصريًا (تدرج + مونوغرام) ومش بيقع.

## صور (من `public/images/` إلى `assets/images/`)

| من (داخل مشروع الموقع) | إلى (داخل flutter_app) |
| --- | --- |
| `public/images/commerce-ecosystem.jpg` | `assets/images/commerce-ecosystem.jpg` |
| `public/images/elafreet-mobile.jpg` | `assets/images/elafreet-mobile.jpg` |
| `public/images/elhawary-store.jpg` | `assets/images/elhawary-store.jpg` |
| `public/images/hero-studio.jpg` | `assets/images/hero-studio.jpg` |
| `public/images/mazaya-mobile.jpg` | `assets/images/mazaya-mobile.jpg` |
| `public/images/radio-khattab.jpg` | `assets/images/radio-khattab.jpg` |
| `public/images/service-design-studio.jpg` | `assets/images/service-design-studio.jpg` |
| `public/images/service-web-mobile.jpg` | `assets/images/service-web-mobile.jpg` |
| `public/images/slide-content-production.jpg` | `assets/images/slide-content-production.jpg` |
| `public/images/slide-digital-ecosystem.jpg` | `assets/images/slide-digital-ecosystem.jpg` |

## لوجوهات شركاء النجاح SVG (جديد — بتتعرض بـflutter_svg)

| من (داخل مشروع الموقع) | إلى (داخل flutter_app) |
| --- | --- |
| `public/assets/brands/artist-store/logo.svg` | `assets/brands/artist-store/logo.svg` |
| `public/assets/brands/elafreet-mobile-store/logo.svg` | `assets/brands/elafreet-mobile-store/logo.svg` |
| `public/assets/brands/elhawary-store/logo.svg` | `assets/brands/elhawary-store/logo.svg` |
| `public/assets/brands/elrayan-store/logo.svg` | `assets/brands/elrayan-store/logo.svg` |
| `public/assets/brands/ferda-kootchi/logo.svg` | `assets/brands/ferda-kootchi/logo.svg` |
| `public/assets/brands/mazaya-mobile-store/logo.svg` | `assets/brands/mazaya-mobile-store/logo.svg` |
| `public/assets/brands/mekawy-store/logo.svg` | `assets/brands/mekawy-store/logo.svg` |
| `public/assets/brands/one-zero-three/logo.svg` | `assets/brands/one-zero-three/logo.svg` |
| `public/assets/brands/radio-khattab/logo.svg` | `assets/brands/radio-khattab/logo.svg` |
| `public/assets/brands/sandy-store/logo.svg` | `assets/brands/sandy-store/logo.svg` |
| `public/assets/brands/sha7en-w-eskreena/logo.svg` | `assets/brands/sha7en-w-eskreena/logo.svg` |
| `public/assets/brands/shawarea-embaba/logo.svg` | `assets/brands/shawarea-embaba/logo.svg` |

باقي الشركاء (10) مالهمش لوجو في الموقع، فبيظهر المونوغرام الملون بتاعهم.

## لوجو مصريكو الرئيسي (جديد — في شريط التطبيق)

| من (داخل مشروع الموقع) | إلى (داخل flutter_app) |
| --- | --- |
| `public/assets/logo/main/logo.svg` | `assets/logo/logo.svg` |

ملحوظة: مجلدات `assets/brands/<slug>/` و`assets/logo/` موجودة في staging
وفيها `.gitkeep` عشان pubspec ما يشتكيش قبل النسخ؛ امسح `.gitkeep` بعد ما
تنسخ الملفات الحقيقية (أو سيبه، مش هيضر).
