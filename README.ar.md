<div align="center">

<img src="https://raw.githubusercontent.com/bahattab/Animeko-Watching-Anime/main/.github/assets/logo.png" alt="Animeko" width="128"/>

# AABA Online Anime

**Animeko + Auto-Bangumi + AniCh: للبحث عن الأنمي وتنزيله ومشاهدته.**

[English](README.md) · **العربية**

</div>

<div dir="rtl">

يجمع هذا المستودع ثلاثة مشاريع مفتوحة حول تطبيق افتراضي واحد. تشاهد في **Animeko**. ويمكن أن يعمل **Auto-Bangumi** في الخلفية لتنزيل الحلقات الجديدة وتسميتها، ثم يشغّلها Animeko. أما **AniCh** فمشغّل ثانٍ اختياري.

| المشروع | دوره هنا | ما يفعله | التقنية | الرخصة |
|---|---|---|---|---|
| **[Animeko](https://github.com/bahattab/Animeko-Watching-Anime)** ⭐ الافتراضي | التطبيق الذي تفتحه | البحث عن الأنمي ومتابعته وتشغيله، مع الدانماكو (تعليقات تتحرك فوق الفيديو) | Kotlin وCompose Multiplatform | AGPL-3.0 |
| **[Auto-Bangumi](https://github.com/bahattab/Auto-Bangumi)** | التنزيل في الخلفية | متابعة خلاصات RSS، وإرسال ملفات التورنت إلى برنامج التنزيل، وتسمية الملفات وترتيبها | Python وVue | MIT |
| **[AniCh](https://github.com/Sle2p/AniCh)** | مشغّل ثانٍ اختياري | بث الأنمي مع الدانماكو ورفع دقة الصورة | Flutter | غير مذكورة |

## البدء السريع

**[نزّل Animeko](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest)** لنظام Windows أو هواتف Android أو Linux، ثم افتحه. هذا كل ما تحتاج إليه للمشاهدة، ففي Animeko مصادر فيديو وتنزيل خاصة به.

أضف الخادم المرافق أدناه فقط إذا أردت تنزيل الحلقات الجديدة تلقائيًا إلى مكتبتك.

## التنزيل التلقائي

</div>

```mermaid
flowchart LR
    RSS[خلاصات RSS] --> AB[Auto-Bangumi]
    AB -->|يرسل التورنت ويسمّي الملفات| QB[qBittorrent]
    QB --> LIB[(مجلد الوسائط)]
    LIB --> JF[Jellyfin]
    JF -->|مصدر بيانات Jellyfin| ANI[Animeko]
```

<div dir="rtl">

يدعم Animeko خادم [Jellyfin](https://jellyfin.org) أصلًا، ويسمّي Auto-Bangumi الملفات بالطريقة التي يفهمها Jellyfin. وبرامج الخادم الثلاثة برامج عادية على حاسوبك. الخطوات أدناه لنظامي Windows 10 و11، وللأنظمة الأخرى راجع [دليل التشغيل المحلي](https://github.com/bahattab/Auto-Bangumi/blob/main/docs/deploy/local.md) في Auto-Bangumi.

### 1. إعداد qBittorrent

1. ثبّت [qBittorrent](https://www.qbittorrent.org/download).
2. من **Tools ← Options ← Web UI**، فعّل واجهة الويب على المنفذ `8080`، وعيّن اسم مستخدم وكلمة مرور.

### 2. إعداد Auto-Bangumi

1. نزّل [`AutoBangumi.exe`](https://github.com/bahattab/Auto-Bangumi/releases/download/windows-4.0.2/AutoBangumi.exe) وانقر عليه نقرًا مزدوجًا. قد يعرض Windows تحذيرًا لأن الملف بلا شهادة توقيع.
2. يفتح المتصفح <http://127.0.0.1:7892>. أكمل معالج الإعداد بهذه القيم لبرنامج التنزيل:

   | الحقل | القيمة |
   |---|---|
   | النوع | qBittorrent |
   | المضيف | `127.0.0.1:8080` |
   | اسم المستخدم وكلمة المرور | بيانات qBittorrent من الخطوة 1 |
   | مسار التنزيل | مجلد لحلقاتك، مثل `C:\Anime\Bangumi` |

3. أضف خلاصات RSS للأعمال التي تتابعها.

### 3. إعداد Jellyfin

1. ثبّت [Jellyfin](https://jellyfin.org/downloads/server)، وافتح <http://localhost:8096> وأنشئ مستخدمًا.
2. أضف مكتبة من نوع **Shows** (المسلسلات) بمجلد التنزيل من الخطوة 2.

لتظهر الحلقات الجديدة أسرع، أنشئ مفتاح API من لوحة تحكم Jellyfin. ثم افتح إضافة **Media library refresh** في Auto-Bangumi، وأدخل المفتاح مع العنوان `http://127.0.0.1:8096`.

### 4. ربط Animeko

في Animeko، افتح **الإعدادات ← إدارة مصادر البيانات**، وأضف **Jellyfin**، ثم أدخل:

| الحقل | القيمة |
|---|---|
| عنوان الخادم | `http://localhost:8096` على الحاسوب نفسه، أو `http://<عنوان IP للحاسوب>:8096` على الهاتف |
| طريقة المصادقة | `usernamePassword` |
| اسم المستخدم وكلمة المرور | بيانات Jellyfin من الخطوة 3 |

تظهر حلقاتك المنزّلة الآن بين مصادر Animeko.

### 5. استخدام زر «تنزيل تلقائي»

إصدارات Animeko التي تحوي زر **تنزيل تلقائي** في صفحة العمل تشترك نيابةً عنك دون نسخ خلاصات RSS:

1. في إعدادات Auto-Bangumi، افتح **المستخدمون والوصول** وأنشئ رمز API بنطاق **API**.
2. في Animeko، اضغط **تنزيل تلقائي**، وأدخل الرمز والعنوان `http://localhost:7892`.
3. اختر نتيجة واضغط **تنزيل**.

لاستخدام الزر من الهاتف، يجب أن يقبل Auto-Bangumi الاتصال من شبكتك. أغلقه، وافتح موجه الأوامر في مجلده، ثم شغّله هكذا:

</div>

```bat
set "HOST=0.0.0.0" && AutoBangumi.exe
```

<div dir="rtl">

ثم أدخل `http://<عنوان IP للحاسوب>:7892` في الهاتف. افعل ذلك على شبكة تثق بها فقط، ولا تتح أيًا من هذه البرامج للإنترنت عبر HTTP غير المشفّر.

## المشاريع

### Animeko (الافتراضي)

تطبيق يجمع البحث عن الأنمي ومتابعته ومشاهدته. وهو متفرّع من [open-ani/animeko](https://github.com/open-ani/animeko).

- واجهة كاملة بالإنجليزية والعربية (من اليمين إلى اليسار)، وبالصينية المبسطة والتقليدية.
- ترجمة آلية للعناوين والملخصات والتعليقات والدانماكو.
- أعمال البالغين مخفية دائمًا.
- مزامنة تقدم المشاهدة مع [Bangumi](https://bangumi.tv).
- جمع مصادر فيديو كثيرة، منها BitTorrent وJellyfin وEmby، واختيار المناسب منها تلقائيًا.
- تنزيل الحلقات للمشاهدة دون اتصال.

[الوصف الكامل](https://github.com/bahattab/Animeko-Watching-Anime/blob/main/README.ar.md) · [التنزيل](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest)

### Auto-Bangumi

ينزّل الأنمي من خلاصات RSS ويرتبه. وهو متفرّع من [EstrellaXD/Auto_Bangumi](https://github.com/EstrellaXD/Auto_Bangumi).

- يدعم Mikan وDMHY وNyaa وخلاصات RSS المجمّعة.
- يجمع الحلقات الفائتة عند الاشتراك في منتصف الموسم.
- يصفّي حسب فريق الترجمة والدقة لتجنّب التكرار.
- يسمّي الملفات لتناسب Plex وJellyfin، مثل `Kakkou no Iinazuke S01E07.mp4`.
- يعمل مع qBittorrent وaria2، ويقبل الإضافات.
- واجهته بالإنجليزية والعربية والصينية المبسطة.

ويعمل على Windows في ملف `.exe` واحد.

[الوصف الكامل](https://github.com/bahattab/Auto-Bangumi#readme) · [التنزيل](https://github.com/bahattab/Auto-Bangumi/releases)

### AniCh

تطبيق لمشاهدة الأنمي عبر الإنترنت مع الدانماكو ورفع دقة الصورة، على منصات متعددة.

- فهرس للأنمي وبحث وسجل مشاهدة وقائمة متابعة.
- دانماكو مع التصفية والإبلاغ.
- التحكم في سرعة التشغيل، والتنزيل للمشاهدة دون اتصال، وتعليقات الحلقات والتقييمات.

يعمل AniCh مستقلًا، وهو غير مرتبط بالخادم أعلاه. واجهته بالصينية. كوده المنشور هو الإصدار 1.0.0، أما إصداراته الجاهزة فأحدث.

[الوصف الكامل](https://github.com/Sle2p/AniCh#readme) · [التنزيل](https://github.com/Sle2p/AniCh/releases/latest)

## محتويات المستودع

| المسار | المحتوى |
|---|---|
| `apps/animeko` | كود Animeko (وحدة فرعية)، التطبيق الافتراضي |
| `apps/auto-bangumi` | كود Auto-Bangumi (وحدة فرعية) |
| `apps/anich` | كود AniCh (وحدة فرعية) |

يبقى كل مشروع في مستودعه، ويسجّل هذا المستودع الإصدار المستخدم من كل منها. لتنزيل كود المشاريع الثلاثة:

</div>

```bash
git submodule update --init --depth 1
```

<div dir="rtl">

## التحديث

- **Animeko:** ثبّت [أحدث إصدار](https://github.com/bahattab/Animeko-Watching-Anime/releases/latest).
- **Auto-Bangumi:** أغلقه، واستبدل بملف `AutoBangumi.exe` الملف الجديد من [الإصدارات](https://github.com/bahattab/Auto-Bangumi/releases)، ثم شغّله. تبقى إعداداتك كما هي.

## الشكر والتقدير

- **[AniCh](https://github.com/Sle2p/AniCh)** من [Sle2p](https://github.com/Sle2p)
- **[Animeko](https://github.com/open-ani/animeko)** من OpenAni والمساهمين فيه
- **[Auto_Bangumi](https://github.com/EstrellaXD/Auto_Bangumi)** من EstrellaXD والمساهمين فيه
- [qBittorrent](https://www.qbittorrent.org) و[Jellyfin](https://jellyfin.org)، ويستخدمهما الخادم المرافق

## الرخص

تغطي [رخصة MIT](LICENSE) الخاصة بهذا المستودع ملفاته هو فقط. ويحتفظ كل مشروع داخل `apps/` برخصته وحقوقه:

- **Animeko:** [AGPL-3.0](https://github.com/bahattab/Animeko-Watching-Anime/blob/main/LICENSE.txt)
- **Auto-Bangumi:** [MIT](https://github.com/bahattab/Auto-Bangumi/blob/main/LICENSE)
- **AniCh:** لا يذكر مستودعه أي رخصة، فتبقى جميع الحقوق لصاحبه. وهو مضمَّن هنا رابطًا إلى مستودعه الأصلي، لا نسخةً منه.

لا يحتوي هذا المستودع على أي فيديو. نزّل فقط ما يسمح به القانون في بلدك.

</div>
