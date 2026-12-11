\version "2.26.0"

\header {
  title = "Chiome erranti"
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
  g1 \stemUp f2 c4 \stemDown g2  c'4 bes2 \stemUp bes, r2 f1 ees2
  \break
    bes,4  f2 bes4 a2 a4 d4 g4. g8 \stemUp f4 bes,4
  \break
  c2 f2. a1 \stemDown g2 \stemUp d4  \stemDown a2 d'4 c'2 c'4 \stemUp f4 \stemDown bes4. bes8 a4 \stemUp d4 f2 \stemDown bes4
  \break
  g4 d'4. d8 c4 \stemUp f2 \stemDown g \stemUp c \stemDown g2. g8 g g4 \stemUp e4 f2 f \stemDown c'2. c'8 c'
  \break
  \omit Staff.TimeSignature
  d'4 a bes2 bes
  \once \override MensuralStaff.TimeSignature.stencil = #ly:text-interface::print
\once \override MensuralStaff.TimeSignature.text = \markup {
  \vcenter {
    \musicglyph "timesig.mensural64"
    \hspace #0.5
    \fontsize #-6
    \override #'(baseline-skip . 1.5)
    \center-column {
      \number "3"
      \number "2"
    }
  }
}
\time 3/2
\scaleDurations 2/3 {
bes1 \stemUp ees2 f2. bes,4 \stemUp c2 f1 f2 c'1 f2 \stemDown g2. \stemUp c4 d2
}
\bar ""
\break
\override MensuralStaff.TimeSignature.style = #'mensural
\once \override MensuralStaff.TimeSignature.stencil = #ly:time-signature::print
\time 4/4
\stemDown g2 g4 g bes2 r4 \stemUp c4 f2. f8 g4 ees4 f2 c r4 \stemDown bes2 bes4
\break
ees2. \stemUp ees8 bes, d2 d r4 \stemDown g8 g8 \stemUp f bes2 bes,8 d d c f2 f
\break
r2 r4 bes,4 ees ees ees2 bes,2 d1\breve \stemDown \once \override Stem.length = #7.5 g\longa \bar "||"


    }
    \addlyrics {
    _ Chiom'erran -- ti _ O chio -- me ij
    _ _ _ _ _ Do ra te in a nel-
    la -- te O chiome, er -- ran -- ti_O chio -- me Do -- ra -- te_in a nel la te
    Do -- ra -- te_in -- a -- nel -- la -- te O co -- me bel -- le_o co -- me o co -- me
    bel -- le o co -- me _ E vo -- la -- te,_e scher -- za -- re ij
    _  _ _ _ _Ben voi Ben voi scher -- zan -- do er -- rate e son 
    dol -- ci gl'er -- ro -- ri Ma non er -- ra -- re ij
    _ _ _ _ in -- al -- lac -- cian -- do_i co -- ri.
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