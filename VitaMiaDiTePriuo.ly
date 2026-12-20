\header {
  title = "Vita mia di te priuo"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)
\score {
\new MensuralStaff \with {
    midiInstrument = "bassoon" % Imposta il suono del coro
    % Aumenta leggermente il margine sinistro del rigo per fare spazio a "Odi"
    \override Clef.X-extent = #'(-4 . 3)
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
  \key c \major
  r2 c'4 a c'2 \stemDUp f4 e \stemDown f2 e \stemUp f2 \stemDown a
  \break
  \stemUp r4 d4 \stemDown a \stemUp f4. f8 f4 e2 e2. c2 g r4 c4
  \break
  g4 e4. e8 e4 d2 d r4 a2 d8 d d4 \stemDown g4 \stemUp f2 f4 a4
  \break
  \stemDown bes8 c bes a g2 a r2 r4 \stemUp e2 fisis8 f f4 \stemDown g4 \stemUp d2 d4 e4 f8 \stemDown g
  \break
  \stemUp f8 e d2 e2 r4 \stemDown a8 a g2. \stemUp e8 e e1 d2 r4 \temDown bes8 b a2. \stemUp f8 f
  \break
  f1 e2 r4 \stemDown b2 b4 b2 b4 a4 g4. g8 g2 r4 \stemUp cisis4 d2 \stemDown g2 r4 a2 a4
  \break
  a2 a4 e4 \stemUp f4. f8 f2 r4 b,4 c2 f2 r4 a4 gisis2 a r1 r2 \stemUp fisis2 g1 c\longa \bar "||"
  } 
    \addlyrics {
    Vi ta mia di te pri uo Sai tu
    ij _ co m'io son vi uo Sai tu ij
    co m'io son vi uo _ Poi che mi man ca_il ve ro Ti
    for mo col pen sie ro Poi che mi man ca il vero ti for mo
    col pen sie ro E ti par_lo, e t'ho no ro E ti par lo,e t'ho-
    no ro E mi ran do l'i ma gi ne non mo ro E mi-
    ran do l'i ma gi ne non mo ro non mo ro non mo ro.    

    }
  }
  \layout {
    \context {
      \MensuralStaff
      \consists Custos_engraver
      % Mantiene lo stile standard su tutti i cambi rigo precedenti
      \override Custos.style = #'mensural
    }
  }
  \midi {
    \tempo 2 = 70
  }
}