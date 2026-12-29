# Fingerprints of six earthquake forecast tests

**These are statistical tests, NOT earthquake warnings.** Nothing here says that an earthquake is coming, or that a place is safe. For safety, follow your national or regional earthquake agency and civil protection authority.

## What this is

A forecast is tested most fairly if its rules were fixed before the earthquakes happened. This repository holds the fingerprints of six such tests. The first hour that can count is 31 December 2026, 15:00 UTC.

A fingerprint (SHA-256) is a string of 64 characters computed from a file. Change one letter and it changes completely; nobody knows a way to make a different file with the same one. So a file shown later with a fingerprint listed here is the same file, unchanged.

It does not show that a test is well made, that a forecast is right, or who wrote it. It also does not show *when* the file was written. Commit dates prove nothing, because their author can set them. What counts is a dated copy of this list kept by somebody else, such as a web archive, or an independent time stamp.

## The six tests

The years are the periods in which events are counted, not times of higher danger. Regions are not named, so that nobody reads them as a warning; they are in the hashed files.

- **Deadly earthquakes** (`reach`). Does a rule that uses only earlier earthquakes cover more of the deadly earthquakes than the best fixed map, when both may mark the same small share of people and time? The marks are worked out years afterwards; no alarm is sent to anybody. Counted: 2027 to 2032. Judged from July 2029, 2031 and 2033.
- **Ocean faults** (`ocean`). On fast faults under the oceans, does a "clock", in which a place that broke recovers slowly, forecast earthquakes better than constant rates? Counted: 2027 to 2035. Judged from July 2030, 2033 and 2036.
- **Early repeats** (`repeats`). On the same faults, do earthquakes return to the same place after a short time less often than chance would have it? Counted: 2027 to 2035. Read in July 2030, too early for a verdict; judged from July 2033 and 2036.
- **Official probabilities** (`official`). In one country they rise with the time since the last earthquake. Turned by us into single numbers, do they fit the coming years better than constant rates? This does not judge the agency. Counted: 2027 to 2046. Decided only in 2050, because sources may speak for three years after an earthquake; progress reports from 2035 and 2040.
- **Published probabilities, several countries** (`world`). The same question for official and scientific probabilities together. Same periods, same dates.
- **Slow slip** (`slowslip`). In one region, faults also move slowly, over days or weeks, and nobody feels it. Does the ground movement of the last slow event help to forecast the wait for the next? Counted: from late January 2027. Judged from January 2029, 2031 and 2033.

A test is decided at the first of its dates that gives a clear answer, except `official` and `world`, where only the last date decides. Any of the six may end without an answer.

## How to read the results

- **All together.** By the rules, whoever quotes one result gives the state of all six: passed, failed, undecided, void or still running.
- **Luck.** Even without any real effect, at least one of six would pass by chance in about one case in five by our main estimates, and in about one in two by the harshest figures we print.
- **Shared earthquakes.** `ocean` and `repeats` use the same ones. `official` is a part of `world`. `reach` may share some with these two. Agreement between these is not separate evidence.
- **Opening.** The files are still closed, except `repeats-v1.list`. Those of a test will be opened before or with its first result, and anything left out will be named. Until then this list proves nothing about them. If a test is never opened, or its result is never reported, count it as not passed.
- **Other work.** The project also runs other forecasts. They are not in this list and never count among the six.

## How to check a file

Compare its fingerprint with the one in `MANIFEST.md`: `shasum -a 256 FILE` (macOS), `sha256sum FILE` (Linux), `certutil -hashfile FILE SHA256` (Windows).

For many files, put them in one folder under the names of the list and run `sh verify.sh FOLDER`. Files that are not there are named, not counted as errors. An entry that is itself a list is checked first; then run `sha256sum -c LIST` or `shasum -a 256 -c LIST` in the folder of that test.
