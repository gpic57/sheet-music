\version "2.26.0"

\header {
  title = "Chiome erranti"
  composer = "Giovan Domenico Montella"
}
%#(set-global-staff-size 40)
\score {
\new MensuralStaff \with {
    midiInstrument = "bassoon" % Imposta il suono del coro
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
  \override Staff.KeySignature.flat-positions = #'((-7 . 6))
  \key f \major
  g1 \stemUp f2 c4 \stemDown g2  c'4 bes2 \stemUp bes, r2 f1 ees2
  \break
    bes,4  f2 bes4 a2 a4 d4 g4. g8 \stemUp f4 bes,4
  \break
  c2 f2. a1 \stemDown g2 \stemUp d4  \stemDown a2 d'4 c'2 c'4 \stemUp f4 \stemDown bes4. bes8 a4 \stemUp d4 f2 \stemDown bes4
  \break
  g4



%\stemDown g4 c'4. c8 bes4
    }
    \addlyrics {
    _ Chiom'erran -- ti _ O chio -- me ij
    _ _ _ _ _ Do ra te in a nel-
    la -- te O chiome erranti O chio me Dorate in a nel la te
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