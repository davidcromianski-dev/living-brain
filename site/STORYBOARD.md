# Site redesign - Scroll storyboard

> ⚠️ DRAFT - Stage 4 of the redesign process. Built from the author's description of
> 2026-12-14; open decisions are listed at the end.

Quoted copy is site text, in Brazilian Portuguese, and is a first draft unless marked as the
author's.

## Principle

Some moments run on their own, and the brain is driven by scroll. The visitor is told to scroll
when scroll is what moves the scene.

## Beats

| # | Beat | What happens | Brief point | Trigger | Duration | Reduced motion | Without WebGL |
|---|---|---|---|---|---|---|---|
| 0 | Opening | A plain AI chat screen. Callout: "Quanto custa manter uma IA burra?" (author). Below it: "Envie a mensagem e descubra." (author). The prompt bar holds a ready message. | Problem | Page load | Static | Same | Same (HTML) |
| 1 | Send | The visitor sends the ready message. | - | Click or Enter | Instant | Same | Same |
| 2 | Bad answer | The answer arrives in blocks: "Estou buscando o contexto, mas minha janela é curta.", "Não achei o motivo. Vou buscar no código, talvez ache algo.", "Achei algo no código, mas não sei se condiz. Vou deduzir que sim e responder." (author), then a wrong answer. | Problem | Auto, after beat 1 | ~8 s, with a skip control | Blocks appear at once | Same (HTML) |
| 3 | Warning | Shortly after, a warning blocks the screen: "Isso é perigoso. Uma resposta assim pode custar muito dinheiro." and "Quer testar uma forma mais inteligente de resolver isso?" with the button "Testar agora" (author). | Problem | Auto, ~1.5 s after beat 2 | Short entrance | Appears at once | Same (HTML dialog) |
| 4 | Living Brain on | The chat switches to Living Brain mode, with the same message ready. | - | Click on "Testar agora", then send | Instant | Same | Same |
| 5 | Dive | The camera enters the chat, everything goes dark, the first glows appear. | 1 | Auto, after send | ~1.2 s | Cut to the dark scene | Static image of the network |
| 6 | Universe | Pulses travel only along the links that are read, card by card. A hint shows that scroll moves the scene, and a discreet hint that cards can be clicked. Clicking a card opens its rule: address, text, source. | 2, 3, 5 | Scroll (pinned section), click on cards | ~4 to 5 screen heights | Each step shown as a still state, advanced by scroll | Static diagram with the same cards and links, clickable |
| 7 | Return | When the answer is ready, a fast pull-back to the chat with a speed distortion. | - | Auto, end of beat 6 | ~0.8 s | Cut | Cut |
| 8 | Good answer | The processing bubble glows; then a complete, reasoned answer arrives. | 5 | Auto, after beat 7 | ~2 s to the answer | Answer appears at once | Same (HTML) |
| 9+ | Rest of the site | Outside the 3D: the two layers, hooks, sources, install, testimonials, FAQ, metrics. | 3, 4, 5 | Native scroll | - | - | - |

## Decided

- No free prompt: the message is fixed (author, 2026-12-14).
- Points 3, 4 and 5 are explained outside the 3D, after the universe (author).
- Cards are clickable and show a specific rule (author).

## Open decisions

1. **The fixed message: a question or a documentation request.**
   - Question, e.g. "Um cliente pode cancelar um pedido depois de 24 horas?": the plain AI deduces
     "yes" from the code; Living Brain reads the cards and answers "no", citing
     `BR-cancelamento-24h`. Shows reading and sources; no card is born.
   - Request, e.g. "Documente: o cliente pode cancelar em até 7 dias.", which contradicts
     `BR-cancelamento-24h`: the plain AI writes it; Living Brain reads, the pulse stops in red,
     and it asks before writing. Shows validation at write time (point 2); no card is born either,
     unless the scene goes on to a confirmed draft.
2. **Who the "dumb AI" is.** The same model without the method, or a generic one. The chat must
   not reproduce any real product's interface or name.
3. **Beat 7 and native scroll.** An automatic scroll back to the top takes over the page scroll,
   which the brief rules out and the B3 audit flagged. Alternative: the return is a camera move
   inside the pinned scene, while the page scroll stays the visitor's.
4. **Beat 7 and vestibular safety.** Fast zoom and speed distortion are the most cited motion
   triggers. Reduced motion replaces them with a cut (as in the table).
5. **Beat 8 glow.** "Blinking and colorful": no more than 3 flashes per second (WCAG 2.3.1), and
   colors from the direction's palette, not a rainbow gradient.
6. **Beat 3 claim.** "Pode custar muito dinheiro" has no source. Keep it qualitative, with no
   figure, as the current site does ("Não promete números").
7. **Mobile.** Desktop-first; the mobile version of beats 5 to 7 is decided in stage 7.
