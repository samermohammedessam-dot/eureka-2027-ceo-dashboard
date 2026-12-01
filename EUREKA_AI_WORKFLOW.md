# EUREKA AI Workflow
**خطط العمل الجاهزة: أنهي أدوات تستخدم لكل نوع شغل**

> القاعدة: **فكرة ← متطلبات ← تصميم ← بناء ← تلميع ← اختبار ← أمان ← نشر**
> ممنوع بيانات مرضى أو عملاء حقيقية في أي مرحلة تطوير أو اختبار.

---

## 1. تطبيقات اعتماد المستشفيات (Healthcare Accreditation Apps)
| الخطوة | الأداة |
|---|---|
| 1. توضيح المعايير والمتطلبات | `mattpocock-skills:grill-me` ← `to-spec` |
| 2. تقسيم الشغل لمهام | `mattpocock-skills:to-tickets` |
| 3. الخطة والبناء | `superpowers:writing-plans` ← `executing-plans` + `test-driven-development` |
| 4. الشكل | `taste-skill` (الاتجاه) ← `impeccable` (التلميع) |
| 5. اختبار في المتصفح | `example-skills:webapp-testing` |
| 6. قبل التسليم | `security-audit` (Cloudflare) + `superpowers:verification-before-completion` |

**Prompt:** `Use superpowers:brainstorming to plan an accreditation readiness app: standards library, self-assessment scoring, gap report, action plan. Arabic/English, mobile-first, demo data only.`

## 2. أنظمة تدقيق وتقييم المستشفيات (Hospital Audit & Assessment)
| الخطوة | الأداة |
|---|---|
| تصميم أداة التقييم ومنطق التسجيل | `mattpocock-skills:grill-me` ← `domain-modeling` |
| البناء | Superpowers (نفس مسار رقم 1) |
| تقرير النتائج Word/PDF | `anthropic-skills:docx` / `pdf` |
| جدول الفجوات Excel | `anthropic-skills:xlsx` |
| الأمان (بيانات حساسة) | `security-audit` **إلزامي** |

**Prompt:** `Build an infection-control audit tool with weighted scoring and an auto-generated PDF gap report. Use fictional hospital "Demo General Hospital".`

## 3. تطبيقات ويب للموبايل (Mobile-Friendly Web Apps)
`superpowers` (بناء) ← `taste-skill` (الاتجاه) ← `impeccable` (تلميع + فحص responsive) ← `example-skills:webapp-testing` (اختبار على مقاس موبايل)

**Prompt:** `/impeccable audit this app at phone width (375px) and fix tap targets, RTL Arabic layout and text sizes.`

## 4. Dashboards وأنظمة تقارير متميزة
| الخطوة | الأداة |
|---|---|
| تحديد المؤشرات (KPIs) | `data:build-dashboard` أو `product-management:metrics-review` |
| الرسوم البيانية | `dataviz` |
| الشكل والتلميع | `impeccable` (أفضل من taste للـ dashboards) |
| تقرير شهري تلقائي | `operations:status-report` + `anthropic-skills:pptx` |

**Prompt:** `/impeccable polish the CEO dashboard: clear KPI hierarchy, calm medical palette, no purple gradients, tabular numbers.`

## 5. العروض التجارية ودراسات الجدوى
| المحتوى | الأداة |
|---|---|
| بحث السوق | `last30days` + `anthropic-skills:deep-research` |
| المنافسين | `marketing:competitive-brief` |
| النموذج المالي | `anthropic-skills:xlsx` |
| الدراسة/العرض | `anthropic-skills:docx` (أو `small-business:proposal-builder`) |
| تنعيم اللغة | `humanizer` |

**Prompt:** `Write a business proposal for a 6-month JCI readiness consultancy for a fictional 300-bed hospital: scope, phases, team, timeline, fees table. Output as docx.`

## 6. عروض PowerPoint احترافية
`anthropic-skills:pptx` (+ `anthropic-skills:theme-factory` أو `brand-guidelines` لألوان Eureka) ← `humanizer` للنصوص

**Prompt:** `Create a 15-slide pptx for a hospital board: "Patient Safety Culture Roadmap 2027". One idea per slide, charts where useful, speaker notes.`

## 7. مواد التدريب الصحي
| المادة | الأداة |
|---|---|
| تصميم المنهج | `mattpocock-skills:teach` |
| الشرائح | `anthropic-skills:pptx` |
| الدليل/الكتيّب | `anthropic-skills:docx` |
| اختبار قبلي/بعدي | `mattpocock-skills:to-questionnaire` |
| فيديو قصير | `hyperframes` |

**Prompt:** `Design a 1-day training course on "Medication Safety for Nurses": objectives, agenda, slides (pptx), handout (docx) and a 15-question pre/post test.`

## 8. سوشيال ميديا وفيديوهات تسويقية
`last30days` (إيه اللي بيتكلموا فيه دلوقتي) ← `marketing:content-creation` (المحتوى) ← `humanizer` (طبيعي) ← `hyperframes` (فيديو) أو `canva` (تصميمات)

**Prompt:** `Make a 20-second hyperframes video for Instagram Reels: "3 signs your hospital isn't accreditation-ready", bold captions, Eureka brand colors.`

## 9. تطوير المواقع و SEO
`taste-skill` (الاتجاه) ← `superpowers` (بناء) ← `impeccable` (تلميع) ← `claude-seo:seo-audit` + `seo-schema` + `seo-local` ← `anthropic-skills:mena-health-seo` (محتوى عربي صحي)

**Prompt:** `/claude-seo:seo-audit <site-url> then create MedicalOrganization + Service schema and an Arabic/English content plan for our accreditation services pages.`

## 10. اختبار البرامج والفحص الأمني
| المرحلة | الأداة |
|---|---|
| أثناء البناء | `superpowers:test-driven-development` |
| اختبار الواجهة في المتصفح | `example-skills:webapp-testing` |
| مراجعة التعديلات | `/code-review` و `/security-review` |
| **قبل الإنتاج (إلزامي)** | `security-audit` (Cloudflare): فحص كامل |
| التأكد النهائي | `superpowers:verification-before-completion` |

**Prompt:** `security audit this codebase. Focus on authentication, data isolation between hospitals, and anything that could expose assessment data.`

---

## ملخص سريع: "أنا عايز…"
| عايز… | قول… |
|---|---|
| أبني تطبيق | `superpowers:brainstorming` |
| أوضّح فكرة مش واضحة | `grill-me` |
| شكل حلو من الأول | `taste-skill` |
| أحسّن شكل موجود | `impeccable` |
| عرض / تقرير / شيت | `pptx` / `docx` / `xlsx` |
| كلام طبيعي مش آلي | `humanizer` |
| أعرف الترند | `last30days` |
| SEO | `claude-seo:seo-audit` |
| فيديو | `hyperframes` |
| أطمن على الأمان | `security-audit` |
