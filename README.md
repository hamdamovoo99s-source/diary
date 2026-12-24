# Дневник бойца: мустақил

Файлҳо: index.html (барнома), manifest.json, sw.js, icon-192.png, icon-512.png, schema.sql.

## 1. Пойгоҳи маълумот (Supabase, ройгон)
1. supabase.com -> Sign up -> New project (минтақа: Frankfurt). Паролро нигоҳ доред.
2. SQL Editor -> New query -> мундариҷаи schema.sql -> Run.
3. Authentication -> Sign In / Providers -> Email -> "Confirm email"-ро ХОМӮШ кунед -> Save.
4. Project Settings -> API: нусхаи "Project URL" ва "anon public key".
5. Дар index.html сатри `const SB={url:'PASTE_SUPABASE_URL',key:'PASTE_ANON_KEY'}` -ро бо ин ду қимат пур кунед.

## 2. Хостинг (GitHub Pages, ройгон)
1. github.com -> New repository (масалан diary), Public.
2. "uploading an existing file": ҳамаи файлҳоро кашида гузоред -> Commit.
3. Settings -> Pages -> Source: Deploy from a branch -> main / root -> Save.
4. Пас аз 1-2 дақиқа пайванд: https://НОМИ-ШУМО.github.io/diary/

## 3. Насб дар телефон ва компютер
- Android (Chrome): ... -> "Install app" / "Add to Home screen".
- iPhone (Safari): Share -> "Add to Home Screen".
- Компютер (Chrome/Edge): тугмаи насб дар сатри суроға.

## 4. Бори аввал
1. Паролро эҷод кунед.
2. Ещё -> Облако -> "Войти в облако" -> E-mail ва парол -> "Регистрация".
3. Дастгоҳи дигар: "Восстановить из облака" -> воридшавӣ -> паролро ворид кунед.
4. Маълумоти кӯҳна: дар барномаи пештара "Скачать копию", ин ҷо "Восстановить".

Эзоҳ: лоиҳаи ройгони Supabase баъд аз 7 рӯзи истифоданашавӣ "хоб" меравад (бо як пахш бедор мешавад). Ҳар моҳ "Скачать копию"-ро фаромӯш накунед.
