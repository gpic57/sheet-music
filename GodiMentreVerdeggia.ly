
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
  
    }
    \addlyrics {
    Que sto ch'or si lam peg-
     gia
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