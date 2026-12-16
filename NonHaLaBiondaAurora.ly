\version "2.26.0"

\header {
  title = "Non ha la bionda aurora"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)

\score {
\new MensuralStaff \with {
    midiInstrument = "voice oohs" % Imposta il suono del coro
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
  d1. g2. a4 a4. bes8 \stemUp f8 \stemDown g8 \stemUp f2 f \stemDown bes4 bes4. c'8 g a8 g2 \stemUp c2
  \break
  \stemDown c'4 c'4. d'8 a bes a2 \stemUp d2 r1 r2 r4 \stemDown a2 gis a2.  g4 \stemUp f4 ees2 d2
  \break
  r4 \stemDown g g g a2 bes4 bes8 a8 g4 bes4 \stemUp f2 \stemDown bes r4 \stemUp f4 f f \stemDown g2
  \break
  a4 a8 g \stemUp f4 \stemDown a4 g2 \stemUp c2 r2 r1 r4 f8 e8 d4 f c\breve \stemDown f\longa \bar "||"

    }
    \addlyrics {
    on à la bion d'au ro  ra la
    bion d'au ro  ra _ Al'_hor che_'l ciel fa chia-
    ro ij _ _ _ _ _ _ Del le ro se or na men to più
    ca -- ro Di ro se_il crin s'in fio ra Di ro se_il sen s'ho no ra
    Di ro se_il sen s'ho no ra  An zi_in vi dia ne pren de
    e ver go gno sa di ros sor s'ac cende _ e ver go gno-
    sa di ros sor s'ac cen de Di ros sor s'ac cen de.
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