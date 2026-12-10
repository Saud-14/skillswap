# خطوات رفع المشروع على GitHub (مهم لدرجة P3)

الدرجة تبي: **فروع لكل ميزة + Pull Requests فيها مراجعة + commits موزعة على الثلاثة**.
لذلك **كل واحد يرفع ملفاته بنفسه من حسابه**، والثاني يراجع ويوافق.

## ١. سعود ينشئ المستودع ويرفع الأساس (main)
1. يسوي Repository جديد على GitHub اسمه `skillswap` ويضيف متعب وبشر كـ Collaborators.
2. يفك الضغط عن الملف، ويرفع **كل شيء ما عدا** الملفات المذكورة في الجدول تحت (احذفها مؤقتًا من نسختك قبل الـ commit، أو ارفع الأساس من نسخة نظيفة):
```bash
git init && git branch -M main
git add . && git commit -m "Initial Rails app setup, routes, layout and styles"
git remote add origin https://github.com/<USERNAME>/skillswap.git
git push -u origin main
```
> الأسهل: انسخوا المجلد ثلاث نسخ، وكل واحد يضيف ملفاته بالضبط من الجدول.

ملفات الأساس (تبقى في أول commit): `Gemfile`, `Gemfile.lock`, `config/`, `bin/`, `app/assets/`, `app/views/layouts/`, `app/views/shared/`, `app/helpers/`, `app/controllers/application_controller.rb`, `db/schema.rb`, `README.md`, `test/test_helper.rb`.

## ٢. كل عضو يرفع فرعه (بالترتيب)
لكل فرع:
```bash
git checkout main && git pull
git checkout -b feature/<name>
# انسخ ملفات الفرع فقط
git add <الملفات> && git commit -m "<رسالة واضحة>"
git push -u origin feature/<name>
```
ثم افتح **Pull Request** على GitHub، واكتب في الوصف رقم القصة (مثل US3) وطريقة التجربة.

| الترتيب | الفرع | العضو | الملفات | يراجعه |
|---|---|---|---|---|
| 1 | `feature/auth` | بشر | `app/models/user.rb`, `db/migrate/*create_users*`, `app/controllers/users_controller.rb`, `app/controllers/sessions_controller.rb`, `app/views/users/`, `app/views/sessions/` | سعود |
| 2 | `feature/skills` | بشر | `app/models/skill.rb`, `db/migrate/*create_skills*`, `app/controllers/skills_controller.rb`, `app/views/skills/` | متعب |
| 3 | `feature/offers` | سعود | `app/models/offer.rb`, `db/migrate/*create_offers*`, `app/controllers/offers_controller.rb`, `app/views/offers/` | بشر |
| 4 | `feature/help-requests` | متعب | `app/models/help_request.rb`, `db/migrate/*create_help_requests*`, `app/controllers/help_requests_controller.rb`, `app/views/help_requests/` | سعود |
| 5 | `feature/matching` | متعب | `app/models/match.rb`, `db/migrate/*create_matches*`, `app/controllers/matches_controller.rb`, `app/views/matches/` | بشر |
| 6 | `feature/sessions` | سعود | `app/models/tutoring_session.rb`, `db/migrate/*create_tutoring_sessions*`, `app/controllers/tutoring_sessions_controller.rb`, `app/views/tutoring_sessions/` | متعب |
| 7 | `feature/session-rating` (تغيير العميل) | سعود | `db/migrate/*add_rating_to_tutoring_sessions*` + اكتب في الـ PR إن الـ rating في الموديل والكنترولر | بشر |
| 8 | `feature/report` | متعب | `app/controllers/reports_controller.rb`, `app/views/reports/` | سعود |
| 9 | `feature/dashboard` | بشر | `app/controllers/dashboard_controller.rb`, `app/views/dashboard/` | متعب |
| 10 | `feature/seeds-and-tests` | متعب | `db/seeds.rb`, `test/models/`, `test/integration/` | بشر |

> ملاحظة فرع 7: كود الـ rating موجود داخل `tutoring_session.rb` و `tutoring_sessions_controller.rb`. إذا تبون الفرع يكون أوضح، احذفوا أسطر الـ rating من فرع 6 ثم أضيفوها في فرع 7.

## ٣. المراجعة والدمج
- المراجع يفتح الـ PR ← **Files changed** ← يكتب تعليق واحد على الأقل ← **Review changes → Approve**.
- بعدها صاحب الـ PR يضغط **Merge**. لا أحد يرفع على `main` مباشرة.

## ٤. التأكد في النهاية
```bash
git checkout main && git pull
bundle install
bin/rails db:setup
bin/rails test      # لازم 12 runs, 0 failures
bin/rails server    # http://localhost:3000
```
