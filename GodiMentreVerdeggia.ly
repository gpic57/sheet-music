
\header {
  title = "Godi mentre verdeggia"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)
\score {
\new MensuralStaff \with {
    midiInstrument = "voice oohs" % Imposta il suono del coro
    % Aumenta leggermente il margine sinistro del rigo per fare spazio a "Odi"
    \override Clef.X-extent = #'(-4 . 3)
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
      \once \override TextScript.extra-offset = #'(-13.5 . -1.5)
    _\markup { "odi" }
  \key f \major
  \set Staff.keyAlterations = #`(((0 . -1) . ,FLAT) ((1 . -16) . ,FLAT))
  r\longa r1 r2 c2 c4 d2 d4 e4 f1
  \break
  f1 b \stemUp f2 b1 a2 g a1 g\breve r4 e
  \break
  \stemDown c4 a b g c'2 bisis r4 \stemUp d2 d4 e2 f4 g a2 a r4 a
  \break
  \stemDown a4 a4. a8 a4 \stemUp d2 \stemDown g r4 c' c' c'4. c'8 c4' \stemUp d2 \stemDown g r4 g \stemUp d2
  \break
  r4 \stemDown c'4 g2 \stemUp c cisis1 \stemDown cisis'2 g\longa g1 b,1 r2 \stemUp e4 \stemDown a4 \stemUp d2 \stemDown g4 g a2 
  \break
  a2 r2 a4 d' g2 d'4 c' d'2 d' r1 \stemUp d4 g,4 ees4 d8 c g4
  \break
  \stemDown g4. g8 a4 b2 \stemUp f2 r2 \stemDown c'4 c4 \stem g4 \stemUp g4 f8 ees \stemDown b2 r4 \stemUp b,4. b,8 c4 d2
  \break
  \stemDown g2 \stemUp d4. a,4 f4 ees8 d \stemDown f2 r4 \stemUp a,2 a,4 bisis,2 a,\breve f\longa \bar "||"
    }
    \addlyrics {
    Que sto ch'or si lam peg-
    gia Go di men tre ver deg gia In
    Sua sta gio ne_A pri le Que sto ch'or si lam peg gia Vi-
    uo spir to gen ti le ij _ _ _ _ _ _ _ Conuien
    ij che can gi sti le E que gli oc chi ho mi ci-
    di ij _ _ _ _ _ _ Sien se pol chri d'A mor
    co me son ni di Fien se pol chri d'A mor _ co me son ni-
    di Fien se  pol chri d'A mor co me son ni di.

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