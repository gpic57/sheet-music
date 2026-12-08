\version "2.26.0"

\header {
  title = "Chiome erranti"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)
\score {
\new MensuralStaff \with {
    midiInstrument = "bassoon" % Imposta il suono del coro
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
  \override Staff.KeySignature.flat-positions = #'((-7 . 6))
  \key f \major
  g1 f2 f4 g2  c4 bes2 bes, r2 f1 ees2

      
    }
    \addlyrics {
    Chio -- m'er -- ran -- ti _ O chio -- me ij
    Do ra te_in na nel-
    la -- te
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