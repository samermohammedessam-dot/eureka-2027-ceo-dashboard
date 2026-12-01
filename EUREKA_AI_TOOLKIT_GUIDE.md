# EUREKA AI Toolkit Guide
**دليل الأدوات — Eureka Healthcare Development Experts**

---

## الجزء الأول: دليل عربي مبسط 🇪🇬

### إزاي أشغّل أي أداة؟
فيه طريقتين، والاتنين شغالين:

1. **بالأمر المباشر:** اكتب `/` وبعدها اسم المهارة، مثلاً:
   `/impeccable` أو `/superpowers:brainstorming` أو `/claude-seo:seo-audit`
2. **بالكلام العادي:** اكتب طلبك بالإنجليزي واذكر اسم الأداة، مثلاً:
   *"Use Impeccable to polish this dashboard."*
   Claude هيختار المهارة ويشغّلها لوحده.

### قواعد ذهبية
- ❌ **ممنوع** تحط بيانات مرضى حقيقية أو أسرار عملاء في أي اختبار. استخدم بيانات وهمية زي "Demo Hospital".
- ✅ ابدأ أي مشروع جديد بجلسة جديدة (New session) في نفس الـ repo عشان الأدوات تتحمّل.
- ✅ قبل ما تنشر أي تطبيق للعملاء: لازم **Security Audit** الأول.
- ✅ أداة واحدة لكل مرحلة. ما تشغّلش أداتين بيعملوا نفس الحاجة (شوف جدول التداخل تحت).

---

## الجزء التاني: الأدوات الجديدة

| الأداة | بتعمل إيه (بالبلدي) | أهم الأوامر | إمتى أستخدمها |
|---|---|---|---|
| **Superpowers** | بتمشّي بناء البرامج خطوة بخطوة: فكرة ← خطة ← تنفيذ ← اختبار ← مراجعة | `superpowers:brainstorming` · `writing-plans` · `executing-plans` · `test-driven-development` · `systematic-debugging` · `verification-before-completion` | أي تطبيق أو أداة تقييم جديدة |
| **Matt Pocock Skills** | بتسألك أسئلة صعبة عشان توضّح المطلوب، وبتحوّل الفكرة لمواصفات ومهام | `mattpocock-skills:grill-me` · `to-spec` · `to-tickets` · `diagnosing-bugs` · `teach` · `prototype` | قبل البناء لتوضيح المتطلبات، ولما يظهر bug غريب |
| **Taste Skill** | بتحدد الشكل البصري الأولي (ألوان، خطوط، طابع) | `taste-skill:design-taste-frontend` | بداية أي موقع أو صفحة تسويقية |
| **Impeccable** | بتلمّع التصميم وتكشف عيوبه (تباين، أحجام، شكل "AI") | `/impeccable` + أوامر زي `polish` · `audit` · `critique` | بعد ما الشاشة تتبني، خصوصاً الـ dashboards |
| **Anthropic example-skills** | تصميم واجهات، اختبار تطبيقات ويب، كتابة مستندات مشتركة | `example-skills:frontend-design` · `webapp-testing` · `doc-coauthoring` · `mcp-builder` | اختبار التطبيق في المتصفح، كتابة مستند مع فريق |
| **Word / PowerPoint / Excel / PDF** *(موجودة من قبل)* | إنشاء وتعديل ملفات Office و PDF | `anthropic-skills:docx` · `pptx` · `xlsx` · `pdf` · `skill-creator` | العروض والتقارير والجداول |
| **Humanizer** | بيشيل "ريحة الذكاء الاصطناعي" من الكلام ويخليه طبيعي | `humanizer:humanizer` | قبل نشر أي بوست أو إيميل أو مقال |
| **Last30Days** | بيبحث في آخر 30 يوم على Reddit و HN و GitHub وغيرها | `/last30days <topic>` | أبحاث السوق والترندات |
| **Claude SEO** (`seo-suite`) | تحليل SEO كامل، Schema، محتوى، Local SEO | `claude-seo:seo-audit` · `seo-page` · `seo-schema` · `seo-local` · `seo-content` · `seo-geo` | المواقع وصفحات الخدمات |
| **HyperFrames** | بيعمل فيديوهات من HTML ويطلّعها MP4 | `hyperframes:hyperframes` · `slideshow` · `hyperframes-cli` | فيديوهات السوشيال والتدريب |
| **Cloudflare Security Audit** | فحص أمني عميق للكود قبل النشر | `/security-audit` أو *"security audit this codebase"* | قبل أي إطلاق للعملاء |

---

## الجزء التالت: التداخل، وتستخدم أنهي واحدة؟

| المهمة | استخدم ✅ | ما تستخدمش ❌ (مكرر) |
|---|---|---|
| تخطيط وبناء التطبيق | `superpowers:brainstorming` ← `writing-plans` ← `executing-plans` | `mattpocock-skills:implement` / `wayfinder` (نفس الدور) |
| توضيح المتطلبات | `mattpocock-skills:grill-me` ثم `to-spec` | — |
| الاختبارات (TDD) | `superpowers:test-driven-development` | `mattpocock-skills:tdd` |
| حل الأخطاء | `superpowers:systematic-debugging` (أو `mattpocock-skills:diagnosing-bugs` للحالات المعقدة) | `engineering:debug` |
| مراجعة الكود | `/code-review` (المدمج) | `mattpocock-skills:code-review`، `engineering:code-review`، `superpowers:requesting-code-review` في نفس الوقت |
| الاتجاه البصري الأولي | `taste-skill` (للمواقع والصفحات التسويقية) | `example-skills:frontend-design` |
| تلميع وفحص التصميم | `impeccable` (خصوصاً الـ dashboards) | `design:design-critique` في نفس الوقت |
| Word/PPT/Excel/PDF | `anthropic-skills:docx/pptx/xlsx/pdf` | — (`document-skills` ما اتنصّبش عمداً) |
| Skill creator / canvas / themes | `anthropic-skills:*` | — (اتشال التكرار: `example-skills` بقى فيه 5 مهارات بس) |
| SEO تقني | `claude-seo:*` | `marketing:seo-audit` |
| محتوى صحي عربي و SEO | `anthropic-skills:mena-health-seo` + `claude-seo:seo-content` | — |
| أبحاث السوق | `last30days` (ترندات حديثة) / `anthropic-skills:deep-research` (بحث معمّق) | — |
| فحص الأمان | `security-audit` (Cloudflare) قبل الإطلاق + `/security-review` على التعديلات | — |

---

## الجزء الرابع: أمثلة أوامر جاهزة (انسخ والصق)

**تطبيق جديد**
```
Use superpowers:brainstorming to help me design a mobile-friendly hospital self-assessment app for accreditation readiness (GAHAR / JCI style). Use fictional demo data only.
```
**توضيح متطلبات**
```
/mattpocock-skills:grill-me I want an infection-control audit checklist app for clinics. Ask me hard questions until the requirements are clear, then write a spec with to-spec.
```
**اتجاه بصري**
```
Use taste-skill to propose a premium visual direction for the Eureka Healthcare website: calm, trustworthy, medical, bilingual Arabic/English (RTL).
```
**تلميع Dashboard**
```
/impeccable polish the CEO dashboard in src/ — fix contrast, spacing, typography and anything that looks AI-generated.
```
**عرض PowerPoint**
```
Use the pptx skill to create a 12-slide proposal deck: "Hospital Accreditation Readiness Program" for a fictional 200-bed hospital. Executive tone, Eureka brand colors.
```
**دراسة جدوى Word + Excel**
```
Create a feasibility study for a new outpatient polyclinic: a Word report (docx) plus an Excel financial model (xlsx) with 5-year projections. Use clearly labeled assumptions, not real client data.
```
**أبحاث سوق**
```
/last30days hospital accreditation trends in the Middle East
```
**محتوى سوشيال**
```
Write 5 LinkedIn posts about patient-safety culture for hospital managers, then run humanizer on them so they sound natural.
```
**فيديو تسويقي**
```
Use hyperframes to make a 30-second vertical video (1080x1920) announcing our "Accreditation Bootcamp" training, with animated text and Eureka colors. Render to MP4.
```
**SEO**
```
/claude-seo:seo-audit https://<our-website> — then give me a prioritized fix list in simple language.
```
**فحص أمني**
```
security audit this codebase before we deploy it to the client.
```

---

## الجزء الخامس: مشاكل شائعة وحلها

| المشكلة | الحل |
|---|---|
| الأداة مش ظاهرة | اكتب: *Run bash eureka-ai-toolkit/setup.sh* وافتح **جلسة جديدة**. التفاصيل في `eureka-ai-toolkit/README.md`. |
| Impeccable بيطلع ملاحظات بعد كل تعديل | ده طبيعي (hook). لو مزعج قول: *"ignore impeccable hook warnings for now"*. |
| Last30Days عايز API key | المصادر المجانية شغالة من غير مفاتيح. المفاتيح (X, Perplexity…) اختيارية ومدفوعة؛ ما تضيفهاش غير لو محتاجها. |
| HyperFrames محتاج صوت أو ترجمة | دي إضافات اختيارية مش متنصّبة (Whisper / Kokoro). قول لـ Claude لو محتاجها. |
| Claude SEO بيطلب DataForSEO | خدمة مدفوعة واختيارية. التحليل الأساسي شغال من غيرها. |
