# Eureka AI Toolkit

ده المصدر الرسمي الوحيد لأدوات Claude في **Eureka Healthcare Development Experts**. فيه الأدوات والإعدادات والمهارات الخاصة وطرق الشغل، وكل أداة مثبّتة على نسخة اتراجعت واتجربت. **ما فيش حاجة بتتحدّث لوحدها.**

الإصدار الحالي: راجع ملف `VERSION`، والتغييرات في `CHANGELOG.md`.

## محتويات الـ repo
| المسار | الوظيفة |
|---|---|
| `.claude-plugin/marketplace.json` | المتجر: 10 أدوات، كل واحدة متثبتة على commit محدد |
| `setup.sh` | بيسطّب الأدوات على الجهاز. آمن تشغّله أكتر من مرة، وبيقبل `--check` و `--repin` |
| `apply-to-project.sh` | بيضيف الحزمة لأي مشروع إيوريكا، أو يحدّثها بـ `--refresh` |
| `cloud-environment-setup.sh` | السكريبت اللي بيتحط في إعدادات بيئة Claude Code على الويب |
| `build-skill-zips.sh` + `chat-skills/skills.txt` | بيعمل ملفات ZIP تترفع على Claude Chat |
| `CLAUDE.section.md` | قواعد "أنهي أداة لأنهي شغلانة" |
| `vendor/security-audit/` | نسخة Cloudflare المثبّتة، ومعاها الترخيص بتاعها |
| `skills/` | مكان مهارات إيوريكا الخاصة |
| `docs/` | دليل الأدوات وخطط الشغل |
| `THIRD_PARTY_NOTICES.md` | تراخيص الأدوات الخارجية |

## الأدوات والنسخ
| الأداة | اسم التسطيب | بادئة الأوامر | النسخة | commit |
|---|---|---|---|---|
| Superpowers | `superpowers` | `superpowers:` | 7.0.2 | `22f0b46` |
| Matt Pocock Skills | `mattpocock-skills` | `mattpocock-skills:` | 1.3.2 | `fe3b143` |
| Taste Skill | `taste-skill` | `taste-skill:` | 2.5.1 | `952435f` |
| Impeccable | `impeccable` | `impeccable:` | 4.12.1 | `d0a9235` |
| Anthropic example skills (5) | `example-skills` | `example-skills:` | — | `e4bb5d9` |
| Humanizer | `humanizer` | `humanizer:` | 4.0.0 | `a32f244` |
| Last30Days | `last30days` | `last30days:` | 4.8.1 | `28fc8d4` |
| Claude SEO | `seo-suite` | **`claude-seo:`** ¹ | 2.7.1 | `b209a09` |
| HyperFrames | `hyperframes` | `hyperframes:` | 0.10.5 (CLI 0.10.4) | `54cdf39` |
| Cloudflare Security Audit | جوه كل مشروع | `security-audit` | — | `c1c8a8c` |

¹ اسم التسطيب `seo-suite`، لأن الأسماء اللي بتبدأ بـ `claude-` محجوزة في المتاجر الخاصة. بس الأوامر بتفضل باسمها الأصلي `claude-seo:`، زي `/claude-seo:seo-audit`. ده اتأكد في جلسة سحابية جديدة.

---

## التفعيل: كل منصة لوحدها

### Claude Code على الويب
1. **مرة واحدة:** بيئة Claude Code لازم يكون فيها setup script بمحتوى `cloud-environment-setup.sh`. ده متعمل في بيئتك الـ Default.
2. **كل مرة:** افتح جلسة على أي repo فيه فولدر `eureka-ai-toolkit/`، أو على الـ repo ده نفسه. الأدوات بتتسطّب لوحدها قبل ما Claude يبدأ. ✅ **اتجرّب.**

### Claude Desktop (تبويب Code) أو Claude Code على جهازك
- **مرة واحدة على كل جهاز:** افتح أي مشروع فيه الحزمة واكتب:
  ```
  Run bash eureka-ai-toolkit/setup.sh and show me the result.
  ```
  وبعدها افتح جلسة جديدة. الأدوات هتشتغل في **كل مشاريع الجهاز**. ⏳ **لسه ما اتجربش** على ويندوز ولا ماك (على ويندوز محتاج Git Bash).

### Claude Chat (claude.ai والموبايل وتبويب Chat في Desktop)
الشات العادي بيشغّل **Skills** بس، ومابيشغّلش plugins.
1. نزّل ملفات الـ ZIP من صفحة **Releases** في الـ repo ده، أو اطلب من Claude Code: `Run bash build-skill-zips.sh dist`
2. على claude.ai روح لـ **Customize ← Skills ← Upload a skill** وارفع كل ملف.
3. فعّل المهارة. بعدها هتشتغل لوحدها لما الطلب يناسبها.

| مهارة للشات | تستخدمها في إيه | مثال تكتبه |
|---|---|---|
| `humanizer` | تخلّي الكلام طبيعي مش آلي | `Humanize this LinkedIn post: …` |
| `brainstorming` | تطوير فكرة أو مشروع أو برنامج تدريبي | `Let's brainstorm a hospital accreditation readiness service.` |
| `grilling` | تختبر خطة بأسئلة صعبة | `Grill me on my plan to launch a JCI consulting package.` |
| `security-audit` | مراجعة أمنية لكود بتلزقه في الشات | `Security review this code: …` |

> ⏳ الرفع والاستخدام في الشات **لسه ما اتجربوش**. الملفات عدّت فحص Anthropic للمهارات (skill validator) وفيها التراخيص بتاعتها.
> ℹ️ المهارات المرفوعة بتتزامن كمان مع Claude Code، فممكن تلاقي `humanizer` مرتين هناك. ده متوقع ومش بيضر.
> ❌ Taste Skill (40MB) و Impeccable و SEO و Last30Days و HyperFrames معمولين لـ Claude Code بس.

---

## إضافة الحزمة لمشروع
من جلسة Claude Code فيها الـ repo ده والمشروع التاني:
```
Run bash apply-to-project.sh ../<project-folder> and show me git status in that project.
```
**تحديث مشروع لإصدار أحدث من الحزمة:** `bash apply-to-project.sh ../<project> --refresh`. بعدها راجع `git diff` قبل الـ commit، وده بيكون موافقتك.

## تحديث أداة (موافقة يدوية بس)
1. راجع الـ release notes والكود الجديد بتاع الأداة.
2. غيّر الـ `sha` والـ `version` في `marketplace.json`، وزوّد `VERSION`، واكتب في `CHANGELOG.md`.
3. افتح Pull Request. **ما يتعملش merge غير بموافقتك.**
4. بعد الـ merge: `apply-to-project.sh --refresh` لكل مشروع، وبعدين `setup.sh --repin`.

## ممنوعات
- Claude Mem أو أي أداة مش في المتجر، إلا بعد مراجعة وموافقة.
- أي بيانات مرضى أو عملاء حقيقية، في أي مرحلة.
- أي API keys أو كلمات سر جوه الـ repo.
