\version "2.26.0"

\header {
  title = "Lidia ti lasso ahi lasso"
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
  \time 4/4
  c'2 c' r4 \stemUp e4 \stemDown g2.\stemUp f4 \stemDown a2 a r4 \stemUp c4 g4
  \break
  e2 r1 \stemDown a4 bes4. g8 a c' bes2 a r4 g2 g8 g
  \break
  g4 \stemUp e4 d2 d r4 d2 d8 d8 d4 e f2 f \stemDown bes4 b b2 \stemUp ees4 \stemDown aes4 g2 \stemUp c2
  \break
  \stemDown c'4 c' c'2 \stemUp f4 \stemDown bes4 a2 \stemUp d2 r4 \stemDown bes2 a4 g a8 b c'2 c'2 \stemUp f4 f
  \break
  f2 d4 f4 e2 e r2 a2\stemDown g2 \stemUp e4 d4. d8 g,4 d2 d r4 c2 c8 c
  \break
  c4 \stemDown g4 a \stemUp d4. d8 cisis4 e2 a,2 r2 r1 r4 e2 e8 \stemDown a8 \stemUp d2 d r4 \stemDown a4
  \break
  g4 \stemUp f4 e2 \stemDown a2 \stemUp d e r4 e4 f g a2 d2 g\breve c\longa \bar "||"
    }
    \addlyrics {
    I dia ti las so_ahi las so ahi las
    so Ma in_pegno il cor ti las so Ma se nel
    cor scol pi ta ij _ _ _ _ _ _ Sei tu dol ce Mia vi ta
    ij _ _ _ _ _ _ co me sen za_il cor mi o Vi uer
    dun que pos s'i o Deh ij tu don na po tes si Me co ve
    nir ne_ò ch'io te co mi stes si me co'l mio core _ è
    tè mio core hau re i è tè mio co re haure i.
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