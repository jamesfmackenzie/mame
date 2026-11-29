Namco Linkup build of MAME, 10_2_2023

Greetings!
No changes since the last version in the linkup support, but porting to latest MAME results in better graphics (respect is due to the proper MAME devs for that! )


Instructions:
Download MAME 0.251 or thereabouts.
Paste the jb_build.exe into that MAME folder
Run the included batch files to start a linkup.

Running:
Linkup1to2 
Linkup2to1
Will allow Rave Racer and Ridge Racer 2 to run with 2 players

Supported games (2 player only):
Ridge Racer 2
Rave Racer

Ridge Racer Full Scale (run linkups 1to2 2to3 and 3to1). This is still the Bad ROM version. I will negotiate a release of the good ROMs ASAP (promise)


Also included:
Source files .cpp/.h which I edited to make the linkup work  :-) .
Namcos22.cpp/h
Namco_c139.cpp/h
Throw it all in the mame Source, overwriting the existing files and it should build. See the Namco_c139.cpp file for lots of comments/waffle.


Stay tuned for more updates.