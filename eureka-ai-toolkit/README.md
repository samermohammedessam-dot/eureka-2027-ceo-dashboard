# Eureka AI Toolkit

حزمة أدوات Claude الخاصة بـ **Eureka Healthcare Development Experts**: 10 أدوات، كل واحدة مثبّتة على نسخة (commit) اتراجعت واتجربت. ما فيش أي أداة بتتحدّث لوحدها.

## محتويات الفولدر

| الملف | وظيفته |
|---|---|
| `.claude-plugin/marketplace.json` | "المتجر" الخاص بإيوريكا: الأدوات العشرة، كل واحدة مثبّتة على commit محدد |
| `setup.sh` | بيسطّب الأدوات على الجهاز أو الحاوية. آمن تشغّله أكتر من مرة |
| `cloud-environment-setup.sh` | السكريبت اللي بيتحط في إعدادات بيئة Claude Code على الويب |
| `apply-to-project.sh` | بيضيف الحزمة لأي مشروع تاني من غير ما يمسح حاجة |
| `CLAUDE.section.md` | قواعد "أنهي أداة لأنهي شغلانة" اللي بتتضاف لـ `CLAUDE.md` |
| `build-skill-zips.sh` | بيعمل ملفات ZIP ترفعها على claude.ai عشان تشتغل في الشات العادي |

## الأدوات والنسخ المثبّتة

| الأداة | اسم الـ plugin | النسخة | commit |
|---|---|---|---|
| Superpowers | `superpowers` | 7.0.2 | `22f0b46` |
| Matt Pocock Skills | `mattpocock-skills` | 1.3.2 | `fe3b143` |
| Taste Skill | `taste-skill` | 2.5.1 | `952435f` |
| Impeccable | `impeccable` | 4.12.1 | `d0a9235` |
| Anthropic example skills (5 بس، من غير تكرار) | `example-skills` | — | `e4bb5d9` |
| Humanizer | `humanizer` | 4.0.0 | `a32f244` |
| Last30Days | `last30days` | 4.8.1 | `28fc8d4` |
| Claude SEO | `seo-suite` ¹ | 2.7.1 | `b209a09` |
| HyperFrames | `hyperframes` | skills 0.10.5 / CLI 0.10.4 | `54cdf39` |
| Cloudflare Security Audit | `security-audit` ² | — | `c1c8a8c` |

¹ اسم التسطيب `seo-suite` (لأن الأسماء اللي بتبدأ بـ `claude-` محجوزة في المتاجر الخاصة)، بس **الأوامر نفسها اسمها `claude-seo:`** زي `/claude-seo:seo-audit`، وده اللي اتأكد في جلسة جديدة.
² Cloudflare بيتحط **جوه كل مشروع** في `.claude/skills/security-audit`، فبيرجع لوحده مع أي clone. موجود كمان في المتجر للاستخدام على مستوى الحساب.

## التحديث (يدوي ومتراجَع بس)
1. اقرا الـ release notes والكود الجديد للأداة.
2. غيّر الـ `sha` (والـ `version`) بتاعها في `marketplace.json` واعمل Pull Request.
3. بعد الموافقة شغّل: `bash eureka-ai-toolkit/setup.sh --repin`

`setup.sh` العادي **عمره ما بيحدّث** حاجة. لو لقى نسخة مختلفة عن المثبّتة بيقولك بس.

---

## إزاي تستخدم الأدوات في كل مكان

### 1) Claude Code على الويب (claude.ai/code)
**مرة واحدة بس:** الـ setup script بتاع البيئة لازم يكون فيه محتوى `cloud-environment-setup.sh`. (Claude طلب موافقتك عليه في الجلسة دي. لو ما اتعملش، افتح claude.ai/code ← إعدادات البيئة ← Setup script والصق المحتوى.)

**كل مرة:** افتح جلسة جديدة على أي repo فيه فولدر `eureka-ai-toolkit/`. الأدوات بتتسطّب قبل ما Claude يبدأ (حوالي 30 ثانية).

**اكتب مثلاً:** `/impeccable polish the dashboard`

### 2) Claude Desktop (تبويب Code) أو Claude Code على جهازك
**مرة واحدة على كل جهاز:** افتح المشروع واكتب لـ Claude:
```
Run bash eureka-ai-toolkit/setup.sh and show me the result.
```
وبعدين افتح جلسة جديدة. الأدوات بتتسطّب على **مستوى الجهاز**، يعني بتشتغل في كل مشاريعك على الجهاز ده.

> ⚠️ على ويندوز، السكريبت محتاج Git Bash. ده **لسه ما اتجربش** على ويندوز ولا ماك.

### 3) GitHub repo جديد
في جلسة جوه المشروع الحالي، اكتب لـ Claude:
```
Apply the Eureka AI toolkit to <path-of-new-project> using eureka-ai-toolkit/apply-to-project.sh, then show me git status.
```
السكريبت بيضيف 3 حاجات: فولدر الحزمة، وCloudflare، وقسم في `CLAUDE.md`. **مش بيمسح ولا بيغيّر** أي حاجة موجودة. بعدها اعمل commit.

### 4) Claude Chat العادي (claude.ai والموبايل وتبويب Chat في Desktop)
الشات العادي **مش بيشغّل plugins**، بس بيشغّل **Skills** مرفوعة على حسابك:
1. اطلب من Claude Code: `Run bash eureka-ai-toolkit/build-skill-zips.sh ./zips`
2. على claude.ai روح لـ **Customize ← Skills ← Upload a skill** وارفع كل ملف ZIP.
3. الـ Skills دي بتتزامن كمان مع Claude Code (نسخة 2.1.273 أو أحدث).

| مهارة | تنفع في الشات؟ |
|---|---|
| Humanizer | ✅ متوقّع يشتغل كويس (تعليمات بس). **لسه ما اترفعش ولا اتجرّب** |
| Taste Skill | ⚠️ الملف 29MB، ولسه ما اتأكدناش من حد حجم الرفع |
| Security Audit | ⚠️ ممكن ينفع لمراجعة كود بتلزقه في الشات، بس مش لفحص repo كامل |
| Superpowers و Matt Pocock و Impeccable و SEO و Last30Days و HyperFrames | ❌ معمولين لـ Claude Code (محتاجين ملفات وأوامر وأدوات سطر أوامر) |

### على مستوى الحساب كله (اختياري، للمؤسسات)
لو حسابك **Team أو Enterprise** وإنت Admin: انقل فولدر `eureka-ai-toolkit` لـ repo مستقل (يكون `.claude-plugin/marketplace.json` في الجذر). بعدها من **Organization settings ← Plugins ← Sync from GitHub** اختار الـ repo ده. كده الأدوات توصل لكل أعضاء المؤسسة في كل المنتجات.

> **لسه ما اتجربش:** لسه ما اتأكدناش إن حسابك فيه الصلاحية دي.
