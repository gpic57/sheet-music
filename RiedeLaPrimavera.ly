\version "2.26.0"

\header {
  title = "Riede la primavera"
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
  bes2. bes8 bes bes4 ees4 g2 g c'2. c'8 c'
  \break
  c4 f a2 a

    }
    \addlyrics {
    ie -- de la pri -- ma -- ve -- ra Tor -- na la 
    bel -- la Clo -- ri O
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