\version "2.26.0"

\header {
  title = "Non ha la bionda aurora"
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
  r\breve r1 \stemUp f2 \stemDown g \stemUp d2 f4 \stemDown g4 a2 g4 \stemUp c
  \break
  ees4 f g1 f1 r4 f4 \stemDown bes4. bes8 a4 % Imposta lo stile mensurale per le alterazioni
  \override Staff.Accidental.style = #'mensural
  bis g2
  \break
  g4 g c'4. c8 bis4 c a2 a r4 c'8 a8 bes4 bes8 \stemDown fis8 g4 g4. g4 ees8
  \break

    }
    \addlyrics {
    on à la bion -- d'au -- ro -- ra la
    bion -- d'au -- ro -- ra _ Al'_hor che_'l ciel fa chia-
    ro ij _ _ _ _ _ _ Del -- le ro -- se or -- na -- men -- to più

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