# Lunéa Handmade

Онлайн магазин за ръчно изработени бижута (Next.js App Router, Tailwind 4, shadcn/ui). Интерфейсът е изцяло на български.

Next.js 16 тук има breaking changes спрямо познатото: преди нов Next код виж `node_modules/next/dist/docs/` (подробно в `AGENTS.md`).

## Команди (pnpm)
- `pnpm dev` (localhost:3000), `pnpm lint`, `pnpm build`
- Проверка, че нищо не е счупено: `pnpm exec tsc --noEmit` и `pnpm build`
- Как се пуска/проверя: `.claude/skills/verify/SKILL.md`; `scripts/check.sh` (tsc+lint) върти Stop hook-ът

## Конвенции
- Марката във видимия UI е „Lunéa“ (с é); в идентификатори, ключове и пакети е `lunea`.
- Всички текстове, етикети и метаданни са на български.
- Нови UI примитиви се добавят през shadcn CLI (`components.json`), за да остане стилът `new-york` еднакъв.
- Класове се сливат с `cn()` от `src/lib/utils.ts`.
- Не добавяй пакети без реална нужда.
- Навигацията е настроена за мигновени преходи (prefetch, `loading` състояния). В админа skeleton-и има само за динамични данни.

## Неочевидни особености
- Каталогът е статичен в `src/lib/` (`products.ts` и съседните), няма база.
- Количката и любимите са в localStorage (`lunea-cart-v2`, `lunea-wishlist-v1`, в `cart-provider.tsx`). Ако смениш формата им, вдигни версията в ключа, иначе старите данни чупят клиентите.
- `/admin` е фиктивен: данни от `src/lib/admin/mock/`, без автентикация. В продукция е изключен, освен с env `ADMIN_DEMO=true`. Планът за истински бекенд (Supabase) е в `docs/admin-plan.md`.
- Снимките са временни от Unsplash (`IMAGE_CREDITS.md`), не са финални.
- Продукт и дизайн: `PRODUCT.md`, `DESIGN.md`.

## Работен процес
- Работим директно в `main` (без feature клонове) с малки, ясни commit-и, освен ако не е казано друго.
- Commit и push само когато потребителят поиска: Vercel (проект `lunea-handmade-store`) деплойва автоматично от `main`, така че всеки push отива на живо.
