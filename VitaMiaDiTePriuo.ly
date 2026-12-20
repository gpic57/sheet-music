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
  
  }
    \addlyrics {
    Vi ta mia di te pri uo Sai tu
    ij _ co m'io son vi uo Sai tu ij
    co m'io son vi uo _ Poi che mi man ca_il ve ro Ti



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
    \tempo 2 = 80
  }
}