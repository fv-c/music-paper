\version "2.24.4"

#(set-global-staff-size 17) % ~0.6 cm

\paper {
  #(set-paper-size "a3")

  top-margin = 2.2\cm
  bottom-margin = 1.9\cm
  right-margin = 3.8\cm
  left-margin = 1.7\cm

  tagline = ##f

  indent = 0\cm
  short-indent = 0\cm

  top-system-spacing = #'(
                           (basic-distance . 0)
                           (minimum-distance . 0)
                           (padding . 0)
                           (stretchability . 0))

  last-bottom-spacing = #'(
                            (basic-distance . 0)
                            (minimum-distance . 0)
                            (padding . 0)
                            (stretchability . 0))



  systems-per-page = 32

  %annotate-spacing = ##t %PER ABILITARE LA QUOTATURA (IN SPAZI)
}

\score {
  \new Staff \with {
    \remove Time_signature_engraver
    \remove Clef_engraver
    \remove Bar_engraver
  } \relative c' {
    \repeat unfold 32 {s1\break}
  }

  \layout {

    %#(layout-set-staff-size 17) %SERVE IN CASO DI RIDEFINIZIONE DEI FONT

    \context {
      \Score
      \remove Bar_number_engraver
    }
  }
}