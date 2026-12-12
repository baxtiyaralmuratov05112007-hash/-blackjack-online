# Blackjack Multiplayer

Mustaqil, mobilga mos online Blackjack loyihasi. Bir xonada 2–6 o‘yinchi qatnashadi.

## Rejimlar
- Yopiq xona: 6 belgili kod orqali do‘stlarni taklif qilish.
- Ochiq xona: kutish holatidagi xonalar ro‘yxati.
- O‘yin: umumiy diler, HIT, STAND va DOUBLE.

## Joylashtirish
1. Supabase SQL Editor’da `supabase/migrations/001_blackjack.sql` ni bajaring.
2. `supabase/functions/blackjack-multiplayer/index.ts` kodini `blackjack-multiplayer` Edge Function’ga joylang.
3. Function sozlamasida JWT verification o‘chirilgan bo‘lishi kerak; server o‘yinchi tokenlarini tekshiradi.
4. `index.html` faylini statik hostingga (masalan, GitHub Pages) joylang.

## Xavfsizlik
Service role key faqat Edge Function server muhitida qolishi kerak. Uni HTML yoki ommaviy repozitoriyga joylamang. Hozircha o‘yin virtual, pul tikish yoki pul yechish yo‘q.

## Holat
Bu manba kodlari. Hosting, Realtime xabar almashinuvi va 2–6 qurilmada real multiplayer sinovlari yakunlanmaguncha tayyor mahsulot deb hisoblanmaydi. Keyingi ishlar: qayta ulanish, xonadan chiqish, eskirgan xonalarni tozalash, rate limiting va to‘liq o‘yin qoidalarini tekshirish.
