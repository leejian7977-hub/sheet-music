\version "2.24.3"

\header {
  title = "저 들 밖에 한밤중에"
  subtitle = "새찬송가 123장 - 성탄절 특별찬양"
  composer = "Traditional English Carol"
  arranger = "Flute Duet, Vocal and Piano"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
}

global = {
  \key d \major
  \time 3/4
}

% =========================
% 원곡 선율 편곡
% =========================

verse = \absolute {
  fis'8 e'8 d'4. e'8 |
  fis'8 g'8 a'2 |
  b'8 cis''8 d''4 cis''4 |
  b'4 a'2 |
  b'8 cis''8 d''4 cis''4 |
  b'4 a'4 b'4 |
  cis''4 d''4 a'4 |
  g'4 fis'2 |
  fis'8 e'8 d'4. e'8 |
  fis'8 g'8 a'2 |
  b'8 cis''8 d''4 cis''4 |
  b'4 a'2 |
  b'8 cis''8 d''4 cis''4 |
  b'4 a'4 b'4 |
  cis''4 d''4 a'4 |
  g'4 fis'2 |
}

chorus = \absolute {
  fis'8 e'8 d'4. e'8 |
  fis'8 g'8 a'2 |
  d''4 cis''4 b'4 |
  a'2. |
  d''4 cis''4 b'4 |
  a'4 b'4 cis''4 |
  d''4 a'4 g'4 |
  fis'4 d'2 |
}

intro = \absolute {
  d'4 fis'4 a'4 |
  b'4 a'4 fis'4 |
  g'4 b'4 d''4 |
  cis''4 b'4 a'4 |
}

interlude = \absolute {
  fis'4 a'4 d''4 |
  cis''4 b'4 a'4 |
  g'4 fis'4 e'4 |
  a'2. |
}

ending = \absolute {
  g'2. |
  fis'2.\fermata |
}

% =========================
% 여성중창
% =========================

vocal = {
  \global

  \mark \markup { "Intro" }
  R2.*4

  \mark \markup { "Verse 1" }
  \mp
  \verse

  \mark \markup { "Chorus" }
  \mf
  \chorus

  \mark \markup { "Interlude" }
  R2.*4

  \mark \markup { "Verse 4" }
  \mf
  \verse

  \mark \markup { "Final Chorus" }
  \f
  \chorus

  \mark \markup { "Amen" }
  \p
  \ending
  \bar "|."
}

% =========================
% 플루트 1
% =========================

fluteOne = {
  \global
  \tempo 4 = 100

  \p
  \intro

  R2.*8

  \absolute {
    a'2. |
    fis'2. |
    d''2. |
    cis''2. |
    d''2. |
    fis''2. |
    e''2. |
    d''2. |
  }

  \mf
  \chorus

  \mp
  \interlude

  \mf
  \verse

  \f
  \chorus

  \p
  \ending
  \bar "|."
}

% =========================
% 플루트 2 화음
% =========================

fluteIntroTwo = \absolute {
  fis'2. |
  d'2. |
  d'2. |
  e'2. |
}

fluteVerseTwo = \absolute {
  d'2. |
  fis'2. |
  fis'2. |
  e'2. |
  fis'2. |
  d'2. |
  e'2. |
  d'2. |

  d'2. |
  fis'2. |
  fis'2. |
  e'2. |
  fis'2. |
  d'2. |
  e'2. |
  d'2. |
}

fluteChorusTwo = \absolute {
  d'2. |
  fis'2. |
  fis'2. |
  e'2. |
  fis'2. |
  g'2. |
  e'2. |
  fis'4 d'2 |
}

fluteInterludeTwo = \absolute {
  d'2. |
  e'2. |
  g'2. |
  e'2. |
}

fluteTwo = {
  \global

  \p
  \fluteIntroTwo

  R2.*8

  \absolute {
    fis'2. |
    d'2. |
    fis'2. |
    e'2. |
    fis'2. |
    d'2. |
    e'2. |
    d'2. |
  }

  \mf
  \fluteChorusTwo

  \mp
  \fluteInterludeTwo

  \mf
  \fluteVerseTwo

  \f
  \fluteChorusTwo

  \absolute {
    d'2. |
    d'2.\fermata |
  }

  \bar "|."
}

% =========================
% 피아노 오른손 반주
% =========================
% Piano Right Hand

rightIntro = \absolute {
  d'16 fis' a' d'' fis'' d''
  a' fis' d' fis' a' d'' |
  b16 d' fis' b' d'' b'
  fis' d' b d' fis' b' |
  g16 b d' g' b' d''
  b' g' d' g' b' d'' |
  a16 cis' e' a' cis'' e''
  cis'' a' e' cis' e' a' |
}

rightVerse = \absolute {
  \repeat unfold 2 {
    d'8 fis' a' d'' a' fis' |
    fis'8 a' d'' fis'' d'' a' |
    d'8 fis' b' d'' b' fis' |
    cis'8 e' a' cis'' a' e' |
    d'8 fis' b' fis'' d'' b' |
    d'8 g' b' d'' b' g' |
    cis'8 e' g' a' cis'' e'' |
    d''8 a' fis' a' d'' fis'' |
  }
}

rightChorus = \absolute {
  <d' fis' a'>4
  <fis' a' d''>8 <a' d'' fis''>
  <fis' a' d''>4 |

  <d' fis' a'>4
  <a' d'' fis''>4
  <fis' a' d''>4 |

  <d' fis' b'>4
  <fis' b' d''>8 <b' d'' fis''>
  <fis' b' d''>4 |

  <cis' e' a'>4
  <e' a' cis''>4
  <a' cis'' e''>4 |

  <d' fis' b'>4
  <fis' b' d''>4
  <b' d'' fis''>4 |

  <d' g' b'>4
  <g' b' d''>8 <b' d'' g''>
  <g' b' d''>4 |

  <cis' e' g' a'>4
  <e' g' a' cis''>4
  <g' a' cis'' e''>4 |

  <d' fis' a' d''>2. |
}

rightFinal = \absolute {
  \repeat unfold 2 {
    d'16 fis' a' d'' fis'' d''
    a' fis' a' d'' fis'' a'' |

    d'16 fis' a' d'' a' fis'
    d' fis' a' d'' fis'' d'' |

    b16 d' fis' b' d'' fis''
    b'' fis'' d'' b' fis' d' |

    a16 cis' e' a' cis'' e''
    a'' e'' cis'' a' e' cis' |

    b16 d' fis' b' d'' fis''
    b'' fis'' d'' b' fis' d' |

    g16 b d' g' b' d''
    g'' d'' b' g' d' b |

    a16 cis' e' g' a' cis''
    e'' cis'' a' g' e' cis' |

    d'16 fis' a' d'' fis'' a''
    fis'' d'' a' fis' a' d'' |
  }
}

pianoRight = {
  \global
  \p
  \rightIntro

  \mp
  \rightVerse

  \mf
  \rightChorus

  \mp
  \rightIntro

  \mf
  \rightFinal

  \f
  \rightChorus

  \absolute {
    g'8 b' d'' g'' d'' b' |
    <d' fis' a' d'' fis''>2.
    \arpeggio \fermata |
  }

  \bar "|."
}

% Piano Left Hand

leftIntro = \absolute {
  d,8 a, d fis a d' |
  b,,8 fis, b, d fis b |
  g,,8 d, g, b, d g |
  a,,8 e, a, cis e a |
}

leftVerse = \absolute {
  \repeat unfold 2 {
    d,8 a, d fis a fis |
    d,8 a, d fis a d' |
    b,,8 fis, b, d fis d |
    a,,8 e, a, cis e cis |
    b,,8 fis, b, d fis b |
    g,,8 d, g, b, d g |
    a,,8 e, a, cis e g |
    d,8 a, d fis a d' |
  }
}

leftChorus = \absolute {
  <d, d>4 <a, fis>4 <a, fis>4 |
  <d, d>4 <a, fis>4 <a, fis>4 |
  <b,, b,>4 <fis, d>4 <fis, d>4 |
  <a,, a,>4 <e, cis>4 <e, cis>4 |
  <b,, b,>4 <fis, d>4 <fis, d>4 |
  <g,, g,>4 <d, b,>4 <d, b,>4 |
  <a,, a,>4 <e, g,>4 <e, cis>4 |
  <d, a, d>2. |
}

pianoLeft = {
  \global
  \clef bass

  \leftIntro
  \leftVerse
  \leftChorus
  \leftIntro
  \leftVerse
  \leftChorus

  \absolute {
    g,,8 d, g, b, d g |
    <d,, d, a, d>2.\fermata |
  }

  \bar "|."
}

 

% =========================
% 전체 합주 총보
% =========================

\score {
  <<
    \new Staff \with {
      instrumentName = "Flute 1"
      shortInstrumentName = "Fl.1"
      midiInstrument = "flute"
    } {
      \fluteOne
    }

    \new Staff \with {
      instrumentName = "Flute 2"
      shortInstrumentName = "Fl.2"
      midiInstrument = "flute"
    } {
      \fluteTwo
    }

    \new Staff \with {
      instrumentName = "Vocal"
      shortInstrumentName = "Voc."
      midiInstrument = "choir aahs"
    } {
      \vocal
    }

    \new PianoStaff \with {
      instrumentName = "Piano"
      shortInstrumentName = "Pno."
    } <<
      \new Staff {
        \pianoRight
      }

      \new Staff {
        \pianoLeft
      }
    >>
  >>

  \layout { }

  \midi {
    \tempo 4 = 100
  }
}

