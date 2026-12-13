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
  c4 f a2 a a4 a8 a g4 \stemUp e g1
  \break
  c2 r4 \stemDown c' bes2 r4 \stemUp f2 \stemDown g8 \stemUp ees d2 d8 d f e d4 e f1. bes2
  \break
  f4 f8 f c4 c d1 g2 r2 ees1 bes4. bes8 bes4 c'4 g2. \stemUp f2 \stemDown c'4. c'8 c'4
  \break
  d4 a4. a8 a4 bes a2 a r4 a \stemUp f4 f4. f8 f4 e \stemDown a4. a8 g4
  \break
  \stemUp c2 c
    }
    \addlyrics {
    ie -- de la pri -- ma -- ve -- ra Tor -- na la 
    bel -- la Clo -- ri O -- di la ron -- di -- nel-
    la Ma tu Clo -- ri più bel -- la nel -- la sta -- gion no -- vel -- la
    ser -- bi l'an -- ti -- co ver -- no Deh s'hai pur cin -- to il cor ij
    _ _ _ _ di ghiaccio e -- ter -- no Per -- ché Nin -- fa cru -- del quan -- to gen-
    ti -- le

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