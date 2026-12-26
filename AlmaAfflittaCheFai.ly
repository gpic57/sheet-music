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
  d1. d2 bes1 a1. \stemDown d'2 g2 g r4 e2 e8 e
  \break
  \stemUp e4 c b,2 e r4 \stemDown a2 a8 a a4 \stemUp f4 e2 \stemDown a r a4 g bes4
  \break
  a8 b c'4 c' r a2 a8 a bes2 a r4 \stemUp d2 d8 d c2 d
  \break
  r\breve d'1 r2 f4 f2 f e2 f1 e1 r\breve a1 r2 \stemDown c'4 c' c'2 b2 c'1
  \break
  g2. \stemUp e4 g4. g8 g4 \stemUp b,4 d2 r4 d4 f4. f8 f4 a,4 c2 r4 c d f
  \break
  d2 e r2 f \stemDown c4 bes4 g2 a2r \bar "||"
    }
    \addlyrics {
    L ma_af flit ta che fa i
    ij _ _ _ _ _ _ Chi ti da-
    rà più vi ta ij _ _ _ _ _ _ Se co lei
    per cui vi ui hog gi_è par ti ta ij _ _ _ _
    Ahi son ben fol l'e cie co Ahi Son ben fol l'e cie-
    co Con l'al m'a ra gio nar Con l'al m'a ra gio nar Che non è
    me co ij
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