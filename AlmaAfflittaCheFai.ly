\version "2.26.0"

\header {
  title = "Alma afflitta che fai"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)
\score {
\new MensuralStaff \with {
    midiInstrument = "bassoon" % Imposta il suono del coro
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
  \key c \major 
  r1 a1. \stemUp a,2 f1 e1. \stemDown a2 \stemUp d2 d2.
  \break

    }
    \addlyrics {
    l ma_af flit ta che fa i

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
    \tempo 2 = 60
  }
}