\version "2.26.0"

\header {
  title = "Giunto è pur Lidia il mio"
  composer = "Giovan Domenico Montella"
}

\score {
\new MensuralStaff \with {
    midiInstrument = "bassoon" % Imposta il suono del coro
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
      \clef "petrucci-f3"
      \key c \major
      \override NoteHead.style = #'petrucci
      \override Rest.style = #'mensural
      \time 2/2
      r2 g2
      
      % Semiminima nera su Sol2 (secondo spazio, gambo in su)
      d4
    % Segno inserito direttamente senza variabili
      % Sostituisce la testa della nota sul terzo rigo (f, in chiave petrucci-f3) con il glifo
      \once \override NoteHead.stencil = #ly:text-interface::print
      \once \override NoteHead.text = \markup {
        \combine
        \path #0.22 #'((moveto -0.65 -0.75) (lineto 0.65 0.75)
                       (moveto -0.65 0.75) (lineto 0.65 -0.75)
                       (moveto 0.0 -0.85) (lineto 0.0 0.85)
                       (moveto -0.85 0.0) (lineto 0.85 0.0))
        \with-color #white
        \draw-circle #0.18 #0 ##t
      }
      f1 \stemUp f4 g d e2 d
      \break
      e4 \rest g e f \stemDown g e f2 e r2 d4 d
      \break
      bes4 g2 \stemUp f4 e2 e r2 a1 g e d2. d4 a,2 \stemDown a2 g\breve \stemUp a,2 \stemDown a2
      \break
      \stemUp e2 \stemDown e'2 g\breve e2 r2 r r4 \stemUp d e4. d8 c4 a, bes,2 a, r4 d4
      \break
      % Sostituisce la testa della nota sul terzo rigo (f, in chiave petrucci-f3) con il glifo
      \once \override NoteHead.stencil = #ly:text-interface::print
      \once \override NoteHead.text = \markup {
        \combine
        \path #0.22 #'((moveto -0.65 -0.75) (lineto 0.65 0.75)
                       (moveto -0.65 0.75) (lineto 0.65 -0.75)
                       (moveto 0.0 -0.85) (lineto 0.0 0.85)
                       (moveto -0.85 0.0) (lineto 0.85 0.0))
        \with-color #white
        \draw-circle #0.18 #0 ##t
      }
      f1 f4 f \stemDown g g \stemUp f2 e4 e8 e f2 e r2 r4 f \stemDowna4 a bes4 bes
      \break
      a1 r2 c4 c8 c8 d2 c2 r c4 c8 c d\breve \stemUp
    \once \override Stem.length = #7.5
    g,\longa \bar "||"
    }
    \addlyrics {
      iun -- to è pur Lidia il mi o
      Non sò se deg gia di re ò par-
      ti -- re ò_mo -- ri -- re Las -- so ij _ di -- rò ben i o di-
      rò ben i o che mor -- te_è la par -- ti -- ta Poi-
      che'n la -- scian -- do te la -- scio la vi -- ta _ Poi -- chén la -- scian_do
      te la -- scio la vi -- ta la -- scio la vita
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