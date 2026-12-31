\version "2.26.0"

\header {
  title = "Tu parti ahi lasso"
  composer = "Giovan Domenico Montella"
}
#(set-global-staff-size 26)
\score {
\new MensuralStaff \with {
\override NoteHead.style = #'petrucci

    midiInstrument = "bassoon" % Imposta il suono del coro
  } {
    \new MensuralVoice {
      \clef "petrucci-f3"
  \key c \major
\relative{
   \magnifyMusic 1.3{
  a2 a1 g2 e1 e r1 c'2 c1 b2 g1
  \break
  g1 r4 d4 cisis c8 d e2. e4 e4e4 \stemUp f2
  \break
  e1 r4 \stemDown a4 gisis4 g8 a b2. b4 b b c2 b1 r2 a4 a a2
  \break
  \stemUp fisis4 \stemDown a4 g1 d1 r1 c'2 b a g2. \stemUp f2 e d e e b4 b
  \break
  }
    }
    }
    \addlyrics {
    Tu par ti_ahi las so ij _ _ _ _
    e'l co re mi par te_il tuo par ti-
    re ij _ _ _ _ _ _ _ _ _ E frà'l du-
    bio_e'l mar ti re Men tre ch'io tremo,e pian _ _ go Mu to a-
    man te ri man go Ma se tre man do ag ghiac cio-
    mi fe ra men te tac cio. Par l'il si len tio
    e fan no of fi cio_in tan to Gli oc chi di boc ca, e di pa ro-
    le_il pian to Gl'oc chi di boc ca_e di pa ro le_il pian to.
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