\version "2.24.4"

#(set-global-staff-size 23) % ~0.6 cm

\paper {
  #(set-paper-size "a3landscape")

  top-margin = 2.5\cm
  bottom-margin = 2.5\cm
  right-margin = 2\cm
  left-margin = 3.5\cm
  
  ragged-last-bottom = ##f

  tagline = ##f

  indent = 0\cm
  short-indent = 0\cm



  systems-per-page = 10

  %annotate-spacing = ##t %PER ABILITARE LA QUOTATURA (IN SPAZI)
}

\score {
  \new Staff \with {
    \remove Time_signature_engraver
    \remove Clef_engraver
    \remove Bar_engraver
  } \relative c' {
    \repeat unfold 10 {s1\break}
  }

  \layout {

    %#(layout-set-staff-size 17) %SERVE IN CASO DI RIDEFINIZIONE DEI FONT

    \context {
      \Score
      \remove Bar_number_engraver
    }
  }
}
