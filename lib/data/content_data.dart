import 'models.dart';

/// نصوص وبيانات مستخرجة من agencyHomeData.ts وpricingData.ts وcontactData.ts.
const List<HeroSlide> kHeroSlides = [
  HeroSlide(
    tag: "الحضور الرقمي المؤثر · Digital Presence", headline: "خلّي براندك يبقى الاختيار الأول وسط جمهوره.",
    supportingText: "في مصريكو ميديا، بنساعدك تبني حضور قوي على السوشيال ميديا، وتوصل لعملائك بالطريقة الصح. من أول الفكرة والتصميم وصناعة المحتوى، لحد الإعلانات وتحويل التفاعل لفرص بيع حقيقية.", ctaLabel: "اكتشف خدماتنا",
    image: "assets/images/hero-studio.jpg", accentHex: "#2563EB",
  ),
  HeroSlide(
    tag: "صناعة المحتوى والإبداع · Content & Creativity", headline: "المحتوى اللي يلفت الانتباه.. هو أول خطوة للانتشار.",
    supportingText: "من الفكرة والاسكريبت للتصوير والمونتاج والتصميم، بنصنع محتوى يعبر عن براندك ويخلي الجمهور يتفاعل معاه.", ctaLabel: "شوف إحنا بنقدم إيه",
    image: "assets/images/slide-content-production.jpg", accentHex: "#38BDF8",
  ),
  HeroSlide(
    tag: "الإدارة الرقمية المتكاملة · Complete Digital Management", headline: "إنت ركّز في شغلك.. وإحنا نهتم بوجودك على السوشيال ميديا.",
    supportingText: "إدارة صفحات، صناعة محتوى، إعلانات ممولة، مواقع إلكترونية، تطبيقات موبايل، وحلول ذكاء اصطناعي.. فريق واحد مسؤول عن تطوير براندك.", ctaLabel: "ابدأ مع مصريكو ميديا",
    image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#60A5FA",
  ),
];

const List<AgencyService> kServices = [
  AgencyService(
    id: "srv-social", titleShort: "إدارة السوشيال", title: "إدارة السوشيال ميديا",
    subtitleEn: "Social Media Management",
    description: "إدارة وتنظيم صفحات البراند على مختلف المنصات، ومتابعة المحتوى والتفاعل مع الجمهور.",
    image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#2563EB", isAi: false,
    highlights: ["إدارة جميع المنصات", "متابعة التفاعل اليومي", "الحفاظ على حضور منظم"],
  ),
  AgencyService(
    id: "srv-content-schedule", titleShort: "جدولة المحتوى", title: "جدولة وإدارة المحتوى",
    subtitleEn: "Content Scheduling & Management",
    description: "تنظيم خطة النشر، وتجهيز المحتوى وجدولته، والحفاظ على تواجد مستمر ومنتظم.",
    image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#60A5FA", isAi: false,
    highlights: ["خطة نشر منظمة", "جدولة المحتوى مسبقاً", "استمرارية الظهور للجمهور"],
  ),
  AgencyService(
    id: "srv-script-writing", titleShort: "كتابة السكريبت", title: "صناعة المحتوى وكتابة السكريبت",
    subtitleEn: "Content Creation & Script Writing",
    description: "تطوير الأفكار، وكتابة اسكربتات الفيديوهات والإعلانات، وصناعة محتوى مناسب لطبيعة البراند والجمهور.",
    image: "assets/images/slide-content-production.jpg", accentHex: "#38BDF8", isAi: false,
    highlights: ["أفكار إبداعية مخصصة", "اسكربتات فيديو وإعلانات", "رسائل تناسب طبيعة البراند"],
  ),
  AgencyService(
    id: "srv-production", titleShort: "تصوير ومونتاج", title: "التصوير والمونتاج",
    subtitleEn: "Photography & Video Production",
    description: "إنتاج وتصوير الفيديوهات، والمونتاج الاحترافي، وتجهيز محتوى الريلز والفيديوهات التسويقية.",
    image: "assets/images/slide-content-production.jpg", accentHex: "#38BDF8", isAi: false,
    highlights: ["تصوير وإضاءة احترافية", "مونتاج وإخراج بصري", "محتوى ريلز وفيديوهات تسويقية"],
  ),
  AgencyService(
    id: "srv-design", titleShort: "الهوية البصرية", title: "التصميم والهوية البصرية",
    subtitleEn: "Design & Visual Identity",
    description: "تصميم الإعلانات والمنشورات، وتصميم المنتجات والعروض، وتطوير الهوية البصرية للبراند.",
    image: "assets/images/service-design-studio.jpg", accentHex: "#2563EB", isAi: false,
    highlights: ["تصميم الإعلانات والمنشورات", "تصميم المنتجات والعروض", "تطوير الهوية البصرية للبراند"],
  ),
  AgencyService(
    id: "srv-paid-ads", titleShort: "إعلانات ممولة", title: "الإعلانات الممولة",
    subtitleEn: "Paid Advertising",
    description: "إنشاء وإدارة الحملات الإعلانية، واستهداف الجمهور المناسب، ومتابعة وتحسين الأداء.",
    image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#60A5FA", isAi: false,
    highlights: ["إنشاء وإدارة الحملات", "استهداف الجمهور المناسب", "متابعة وتحسين الأداء"],
  ),
  AgencyService(
    id: "srv-websites", titleShort: "المواقع", title: "المواقع الإلكترونية",
    subtitleEn: "Website Development",
    description: "تصميم وتطوير مواقع الشركات والمتاجر الإلكترونية، وتقديم تجارب رقمية تناسب طبيعة النشاط.",
    image: "assets/images/service-web-mobile.jpg", accentHex: "#2563EB", isAi: false,
    highlights: ["مواقع تعريفية للشركات", "متاجر إلكترونية متكاملة", "تجارب رقمية متجاوبة"],
  ),
  AgencyService(
    id: "srv-mobile-apps", titleShort: "تطبيقات الموبايل", title: "تطبيقات الموبايل",
    subtitleEn: "Mobile Applications",
    description: "تصميم وتطوير تطبيقات الهواتف لتسهيل وصول الشركات لعملائها وتقديم خدماتها بشكل رقمي.",
    image: "assets/images/service-web-mobile.jpg", accentHex: "#38BDF8", isAi: false,
    highlights: ["تسهيل وصول العملاء للخدمة", "تجربة استخدام سلسة على الهاتف", "حلول رقمية تناسب النشاط"],
  ),
  AgencyService(
    id: "srv-print-outdoor", titleShort: "الدعاية والإعلان", title: "الدعاية والإعلان",
    subtitleEn: "Advertising & Print Production",
    description: "تجهيز وتنفيذ الحلول الإعلانية والتسويقية التي تساعد البراند على الانتشار وتعزيز حضوره.",
    image: null, accentHex: "#60A5FA", isAi: false,
    highlights: ["تجهيز وتنفيذ الحلول الإعلانية", "مواد مطبوعة وهوية موحدة", "تعزيز حضور البراند وانتشاره"],
  ),
  AgencyService(
    id: "srv-community", titleShort: "بناء المجتمع", title: "إدارة الجمهور وبناء المجتمع",
    subtitleEn: "Community Management",
    description: "تنظيم التواصل مع العملاء، ومتابعة التفاعل، وبناء علاقة مستمرة بين البراند وجمهوره.",
    image: null, accentHex: "#38BDF8", isAi: false,
    highlights: ["تنظيم التواصل مع العملاء", "متابعة التفاعل والردود", "بناء علاقة مستمرة مع الجمهور"],
  ),
  AgencyService(
    id: "srv-ai", titleShort: "حلول Ai", title: "حلول الذكاء الاصطناعي",
    subtitleEn: "AI Solutions",
    description: "توظيف أحدث أدوات وتقنيات الذكاء الاصطناعي في البحث، والتخطيط، وصناعة المحتوى، والتصميم، والإنتاج، وتطوير الحلول الرقمية.",
    image: null, accentHex: "#38BDF8", isAi: true,
    highlights: ["البحث والتخطيط الذكي", "دعم صناعة المحتوى والتصميم", "الإنتاج وتطوير الحلول الرقمية"],
  ),
];

const List<PricingTier> kPricingTiers = [
  PricingTier(
    id: "starter", name: "باقة البداية", tagline: "مثالية للبراندات الناشئة",
    price: "تواصل معنا", priceNote: "سعر مخصص حسب احتياجك", cta: "ابدأ الآن",
    badge: null, accentHex: "#38BDF8", isPopular: false,
    features: [
      PricingFeature("إدارة منصة سوشيال ميديا واحدة", highlight: false),
      PricingFeature("جدولة وإدارة المحتوى الشهري", highlight: false),
      PricingFeature("8 منشورات شهرياً", highlight: true),
      PricingFeature("تصميم كافيهات وجرافيك", highlight: false),
      PricingFeature("تقرير أداء شهري", highlight: false),
      PricingFeature("دعم فني خلال ساعات العمل", highlight: false),
    ],
  ),
  PricingTier(
    id: "growth", name: "باقة النمو", tagline: "للبراندات اللي عايزة تنمو بشكل أسرع",
    price: "تواصل معنا", priceNote: "سعر مخصص حسب احتياجك", cta: "اختار باقة النمو",
    badge: "الأكثر طلباً", accentHex: "#60A5FA", isPopular: true,
    features: [
      PricingFeature("إدارة 3 منصات سوشيال ميديا", highlight: false),
      PricingFeature("جدولة وإدارة المحتوى الشهري", highlight: false),
      PricingFeature("20 منشوراً شهرياً", highlight: true),
      PricingFeature("صناعة المحتوى وكتابة السكريبت", highlight: false),
      PricingFeature("تصوير ومونتاج (يوم/شهر)", highlight: true),
      PricingFeature("تصميم وهوية بصرية متكاملة", highlight: false),
      PricingFeature("تقارير أداء أسبوعية وشهرية", highlight: false),
      PricingFeature("استشارة تسويقية شهرية", highlight: false),
      PricingFeature("دعم فني على مدار اليوم", highlight: false),
    ],
  ),
  PricingTier(
    id: "pro", name: "باقة البراند", tagline: "حل متكامل للبراندات الكبيرة",
    price: "تواصل معنا", priceNote: "سعر مخصص حسب احتياجك", cta: "احجز استشارة",
    badge: null, accentHex: "#93C5FD", isPopular: false,
    features: [
      PricingFeature("إدارة كل منصات السوشيال ميديا", highlight: true),
      PricingFeature("محتوى غير محدود شهرياً", highlight: true),
      PricingFeature("تصوير ومونتاج (أسبوعي)", highlight: true),
      PricingFeature("هوية بصرية كاملة ومتجددة", highlight: false),
      PricingFeature("إعلانات ممولة وإدارة ميزانية", highlight: false),
      PricingFeature("موقع إلكتروني أو تطبيق موبايل", highlight: false),
      PricingFeature("حلول ذكاء اصطناعي مخصصة", highlight: false),
      PricingFeature("تقارير يومية وأسبوعية وشهرية", highlight: false),
      PricingFeature("مدير حساب مخصص", highlight: true),
      PricingFeature("دعم فني 24/7 على مدار السنة", highlight: false),
    ],
  ),
];

const List<FaqItem> kPricingFaq = [
  FaqItem("هل الأسعار ثابتة أم قابلة للتفاوض؟", "الأسعار مخصصة لكل براند حسب احتياجاته الفعلية. تواصل معنا ونعمل معك خطة تناسب ميزانيتك."),
  FaqItem("هل فيه عقود طويلة المدة؟", "عندنا خيارات شهرية وسنوية. العقود السنوية بتوفر لك خصم خاص."),
  FaqItem("إيه الفرق بين الباقات؟", "الفرق في عدد المنصات، حجم المحتوى، التصوير، والدعم. كل باقة مبنية على احتياجات مرحلة مختلفة."),
  FaqItem("هل ممكن أغير الباقة بعد الاشتراك؟", "أيوه، تقدر تترقى لباقة أعلى في أي وقت. بنضمن التحويل السلس بدون انقطاع."),
];

const List<String> kPlatformOptions = ["فيسبوك", "إنستجرام", "تيك توك", "يوتيوب", "سناب شات", "موقع / متجر", "لسه بنبدأ"];

const List<String> kActivitySuggestions = ["متجر إلكتروني", "موبايلات وإلكترونيات", "ملابس وأزياء", "مطاعم وكافيهات", "تجميل وعناية", "خدمات وشركات"];


/// أقسام الإبداع السبعة — fallback بنفس محتوى الداشبورد الحالي.
const List<Department> kDepartments = [
  Department(slug: "design", titleAr: "قسم التصميم والإبداع", titleShortAr: "قسم الإبداع", titleEn: "DESIGN DEPARTMENT", description: "مسؤول عن التصميمات الإعلانية، والهوية البصرية، وتصميم المنتجات، وكل التفاصيل البصرية اللي بتخلي البراند يظهر بشكل مميز واحترافي.", image: "assets/images/service-design-studio.jpg", accentHex: "#2563EB"),
  Department(slug: "content", titleAr: "قسم صناعة المحتوى", titleShortAr: "قسم المحتوى", titleEn: "CONTENT CREATION DEPARTMENT", description: "من الأفكار وكتابة السكريبتات، للتصوير والمونتاج وإنتاج الفيديوهات، بنصنع محتوى يشد الانتباه ويوصل رسالة البراند.", image: "assets/images/slide-content-production.jpg", accentHex: "#38BDF8"),
  Department(slug: "media-buying", titleAr: "قسم الإعلانات الممولة", titleShortAr: "قسم الإعلانات", titleEn: "MEDIA BUYING DEPARTMENT", description: "تخطيط وإدارة الحملات الإعلانية وتحليل نتائجها، بهدف الوصول للجمهور المناسب وتحقيق أفضل استفادة من الميزانية.", image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#60A5FA"),
  Department(slug: "development", titleAr: "قسم البرمجة والتطوير", titleShortAr: "قسم البرمجة", titleEn: "DEVELOPMENT DEPARTMENT", description: "تصميم وتطوير المواقع الإلكترونية وتطبيقات الموبايل، وتقديم حلول رقمية تساعد الشركات على تطوير أعمالها.", image: "assets/images/service-web-mobile.jpg", accentHex: "#2563EB"),
  Department(slug: "digital-marketing", titleAr: "قسم التسويق الإلكتروني", titleShortAr: "قسم التسويق", titleEn: "DIGITAL MARKETING DEPARTMENT", description: "بناء الخطط التسويقية، وتحديد الجمهور المستهدف، وتطوير استراتيجيات تساعد البراند على الانتشار والنمو.", image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#2563EB"),
  Department(slug: "social-media", titleAr: "قسم خدمات السوشيال ميديا", titleShortAr: "قسم السوشيال", titleEn: "SOCIAL MEDIA SERVICES", description: "إدارة الصفحات، وتنظيم المحتوى، والجدولة والنشر، ومتابعة التفاعل مع الجمهور، والحفاظ على حضور مستمر ومنظم للبراند.", image: "assets/images/hero-studio.jpg", accentHex: "#38BDF8"),
  Department(slug: "ai", titleAr: "قسم الذكاء الاصطناعي", titleShortAr: "قسم AI", titleEn: "ARTIFICIAL INTELLIGENCE DEPARTMENT", description: "استخدام تقنيات الذكاء الاصطناعي في تطوير الأفكار، وصناعة المحتوى، والتصميم، وتحليل البيانات، وتسريع تنفيذ المهام وتقديم حلول إبداعية وتقنية جديدة.", image: "assets/images/slide-digital-ecosystem.jpg", accentHex: "#38BDF8"),
];
