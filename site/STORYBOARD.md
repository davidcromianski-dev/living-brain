# Site redesign - Scroll storyboard

> Stage 4 of the redesign process. Built from the author's description and decisions of
> 2026-12-14. Approved by the author on 2026-12-14.

Quoted copy is site text, in Brazilian Portuguese, and is a first draft unless marked as the
author's.

## Principle

Some moments run on their own, and the brain is driven by scroll. The visitor is told to scroll
when scroll is what moves the scene.

## Beats

| # | Beat | What happens | Brief point | Trigger | Duration | Reduced motion | Without WebGL |
|---|---|---|---|---|---|---|---|
| 0 | Opening | A plain AI chat screen. Callout: "Quanto custa manter uma IA burra?" (author). Below it: "Envie a mensagem e descubra." (author). The prompt bar holds a ready message: "Quero que o cliente possa cancelar o pedido em até 7 dias." (author). | Problem | Page load | Static | Same | Same (HTML) |
| 1 | Send | The visitor sends the ready message. | - | Click or Enter | Instant | Same | Same |
| 2 | Bad answer | The answer arrives in blocks: "Estou buscando o contexto, mas minha janela é curta.", "Não achei o motivo. Vou buscar no código, talvez ache algo.", "Achei algo no código, mas não sei se condiz. Vou deduzir que sim e responder." (author), then a wrong answer: it changes the deadline in the code and the documentation keeps saying 24 hours, with no record of the change or of where it came from (the failure the evaluation measured without the plugin, see `BRIEF.md`, Evidence; revised on 2026-12-15, the author reviews the final wording). | Problem | Auto, after beat 1 | ~8 s, with a skip control | Blocks appear at once | Same (HTML) |
| 3 | Warning | Shortly after, a warning blocks the screen: "Isso é perigoso. Uma resposta assim pode custar muito dinheiro." and "Quer testar uma forma mais inteligente de resolver isso?" with the button "Testar agora" (author). | Problem | Auto, ~1.5 s after beat 2 | Short entrance | Appears at once | Same (HTML dialog) |
| 4 | Living Brain on | The chat switches to Living Brain mode, with the same message ready. | - | Click on "Testar agora", then send | Instant | Same | Same |
| 5 | Dive | The camera enters the chat, everything goes dark, the first glows appear. | 1 | Auto, after send | ~1.2 s | Cut to the dark scene | Static image of the network |
| 6 | Universe | Scroll flies the camera forward through a 3D field of neurons; neurons pass close to the page edges and fall behind, like travelling through space (author, stage 5). Unrelated neurons fire short, dim cyan pulses along their own links, like a living brain (author, stage 6). The business area lights up. The request travels as green lightning only along the fibres that are read: `INDEX.md`, `MANIFEST.md`, then `BR-cancelamento-24h`, where the lightning stops in red: the request contradicts the rule. No document is written. A hint shows that scroll moves the scene, and a discreet hint that neurons can be clicked. Hovering a neuron shows its name; clicking it opens its card: address, text, source. | 2, 3, 5 | Scroll (pinned section), hover and click on neurons | ~4 to 5 screen heights | Each step shown as a still state, advanced by scroll | Static diagram with the same neurons and links, clickable |
| 7 | Return | When the answer is ready, a fast camera pull-back to the chat with a speed distortion, inside the pinned scene. The page scroll stays the visitor's. | - | End of beat 6 (scroll) | ~0.8 s | Cut | Cut |
| 8 | Good answer | The processing bubble glows in the palette's green, under 3 flashes per second. Then a complete, reasoned answer: it names the contradiction, cites `BR-cancelamento-24h`, asks what must be confirmed before writing, and says nothing was written yet. It closes by saying that, once confirmed, the code, the wiki and the changelog change together, with the source recorded (point 4). | 2, 5 | Auto, after beat 7 | ~2 s to the answer | Answer appears at once | Same (HTML) |
| 9+ | Rest of the site | Outside the 3D, on navy and black sections: the two layers, hooks, sources, install, testimonials, FAQ, metrics. | 3, 4, 5 | Native scroll | - | - | - |

## Decided

- The fixed message is a documentation request written as a plain prompt: "Quero que o cliente
  possa cancelar o pedido em até 7 dias." (author).
- The "dumb AI" is the same model without the method (author). The chat does not reproduce any
  real product's interface or name.
- No free prompt (author).
- Points 3, 4 and 5 are explained outside the 3D, after the universe (author).
- Neurons are clickable: hover shows the name, a click opens a card with the rule and its source
  (author, stage 5).
- Beat 7 is a camera move inside the pinned scene; the page scroll is never taken over (author).
- Fast zoom and distortion become a cut under reduced motion; glows stay under 3 flashes per
  second and inside the palette (author).
- The warning in beat 3 states no figure (author).
- The "before" shows only failures the evaluation measured without the plugin: documentation left
  behind, the AI summary updated without the wiki, no source recorded. It does not show the plain
  agent silently deciding a documented rule, which the evaluation does not support (2026-12-15).

## Open for stage 7

- The mobile version of beats 5 to 7.
- The exact copy of beats 2, 3 and 8, written from the example product's cards.
