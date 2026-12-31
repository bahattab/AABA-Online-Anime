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

يدعم Animeko خادم [Jellyfin](https://jellyfin.org) أصلًا، ويسمّي Auto-Bangumi الملفات بالطريقة التي يفهمها Jellyfin. يشغّل الملف `compose.yaml` برامج الخادم الثلاثة معًا، فلا يحتاج أي من التطبيقين إلى تعديل.

### 1. تشغيل الخادم

تحتاج إلى Git و[Docker](https://docs.docker.com/get-docker/) مع Docker Compose.

</div>

```bash
git clone https://github.com/bahattab/AABA-Online-Anime.git
```

```bash
cd AABA-Online-Anime
```

```bash
git submodule update --init --depth 1 apps/auto-bangumi
```

```bash
docker compose up -d --build
```

<div dir="rtl">

تُحفظ الحلقات في `data/media`. لتغيير المجلد أو المنطقة الزمنية أو مالك الملفات، انسخ `.env.example` إلى `.env` وعدّله قبل تشغيل الخادم.

### 2. إعداد qBittorrent

اعرض كلمة المرور المؤقتة:

</div>

```bash
docker compose logs qbittorrent
```

<div dir="rtl">

ثم افتح <http://localhost:8080>، وسجّل الدخول باسم `admin`، وعيّن كلمة مرور خاصة بك من خيارات واجهة الويب.

### 3. إعداد Auto-Bangumi

افتح <http://localhost:7892> وأكمل معالج الإعداد بهذه القيم لبرنامج التنزيل:

| الحقل | القيمة |
|---|---|
| النوع | qBittorrent |
| المضيف | `qbittorrent:8080` |
| اسم المستخدم وكلمة المرور | بيانات qBittorrent من الخطوة 2 |
| مسار التنزيل | `/downloads/Bangumi` |

ثم أضف خلاصات RSS للأعمال التي تتابعها.

### 4. إعداد Jellyfin

1. افتح <http://localhost:8096> وأنشئ مستخدمًا.
2. أضف مكتبة من نوع **Shows** (المسلسلات) بالمجلد `/media/Bangumi`. يظهر المجلد بعد أول تنزيل.

لتظهر الحلقات الجديدة أسرع، أنشئ مفتاح API من لوحة تحكم Jellyfin. ثم افتح إضافة **Media library refresh** في Auto-Bangumi، وأدخل المفتاح مع العنوان `http://jellyfin:8096`.

### 5. ربط Animeko

في Animeko، افتح **الإعدادات ← إدارة مصادر البيانات**، وأضف **Jellyfin**، ثم أدخل:

| الحقل | القيمة |
|---|---|
| عنوان الخادم | `http://localhost:8096` على الحاسوب نفسه، أو `http://<عنوان IP للحاسوب>:8096` على الهاتف |
| طريقة المصادقة | `usernamePassword` |
| اسم المستخدم وكلمة المرور | بيانات Jellyfin من الخطوة 4 |

تظهر حلقاتك المنزّلة الآن بين مصادر Animeko.

> **الوصول عبر الشبكة:** لا تُفتح صفحتا Auto-Bangumi وqBittorrent إلا على الحاسوب الذي يشغّلهما. أما Jellyfin فمتاح لشبكتك المحلية كي تصل إليه الهواتف. لا تتحه للإنترنت عبر HTTP غير المشفّر.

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

ويعمل أيضًا على Windows دون Docker، في ملف `.exe` واحد.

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
| `compose.yaml` | الخادم المرافق |
| `docker/auto-bangumi.Dockerfile` | يبني نسخة Auto-Bangumi المتفرّعة بواجهتها العربية |

يبقى كل مشروع في مستودعه، ويسجّل هذا المستودع الإصدار المستخدم من كل منها. لتنزيل كود المشاريع الثلاثة:

</div>

```bash
git submodule update --init --depth 1
```

<div dir="rtl">

## التحديث

نزّل أحدث نسخة من هذا المستودع:

</div>

```bash
git pull
```

<div dir="rtl">

ثم نسخة Auto-Bangumi المطابقة لها:

</div>

```bash
git submodule update --init --depth 1 apps/auto-bangumi
```

<div dir="rtl">

ثم أعد بناء الخادم وتشغيله:

</div>

```bash
docker compose up -d --build
```

<div dir="rtl">

لا تستخدم زر التحديث داخل Auto-Bangumi، فهو يثبّت نسخة المشروع الأصلي دون تعديلات هذه النسخة.

## الرخص

تغطي [رخصة MIT](LICENSE) الخاصة بهذا المستودع ملفاته هو فقط: إعداد الخادم والتوثيق. ويحتفظ كل مشروع داخل `apps/` برخصته وحقوقه:

- **Animeko:** [AGPL-3.0](https://github.com/bahattab/Animeko-Watching-Anime/blob/main/LICENSE.txt)
- **Auto-Bangumi:** [MIT](https://github.com/bahattab/Auto-Bangumi/blob/main/LICENSE)
- **AniCh:** لا يذكر مستودعه أي رخصة، فتبقى جميع الحقوق لصاحبه. يكتفي هذا المستودع بالربط إليه.

لا يحتوي هذا المستودع على أي فيديو. نزّل فقط ما يسمح به القانون في بلدك.

</div>
