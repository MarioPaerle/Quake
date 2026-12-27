# Fingerprints of six earthquake forecast tests

**DRAFT. The list of fingerprints is not final.**

**These are statistical tests, NOT earthquake warnings.** Nothing here says that an earthquake is coming, or that a place is safe. For safety, follow your national or regional earthquake agency and civil protection authority.

## What this is

A forecast can only be tested fairly if its rules were fixed before the earthquakes happened. This repository holds the fingerprints of six such tests. The rules were fixed in December 2026, before the first event that can count.

A fingerprint (SHA-256) is a string of 64 characters computed from a file. Change one letter and the fingerprint changes completely; nobody knows a way to make a different file with the same one. So, if a file shown later has the fingerprint listed here, it is the same file, unchanged.

It does not show that a test is well made, that a forecast is right, or who wrote it. By itself it also does not show *when* the file was written.

**What counts as the date.** The author of a commit can set its date freely, so the commit dates here prove nothing. What counts is the moment from which others could see the fingerprints, that is, when this repository was public, or a time stamp from an independent service.

## The six tests

The years below are the periods in which events are counted. They are not times of higher danger. Names of regions are left out on purpose, so that nobody reads them as a warning; they are in the hashed files.

- **Deadly earthquakes** (`reach`). Does a rule that uses only earlier earthquakes cover more of the deadly earthquakes than the best fixed map, when both may mark the same small share of people and time? The marks are bookkeeping, worked out years afterwards; no alarm is sent to anybody. Counted: 2027 to 2032. Judged from July 2029, July 2031 and July 2033.
- **Ocean faults** (`ocean`). On fast faults under the oceans, does a "clock", in which a place that broke recovers slowly, forecast earthquakes better than constant rates? Counted: 2027 to 2035. Judged from July 2030, July 2033 and July 2036.
- **Early repeats** (`repeats`). On the same ocean faults, do earthquakes return to the same place after a short time less often than chance would have it? Counted: 2027 to 2035. Read in July 2030, too early for a verdict, and judged from July 2033 and July 2036.
- **Official probabilities** (`official`). The official long-term probabilities of one country rise with the time since the last earthquake. Do they describe the coming years better than constant rates? Counted: 2027 to 2046. Judged in 2050, three years after the period ends; progress reports cover the years to 2031 and to 2036.
- **Published probabilities, several countries** (`world`). The same question for official and scientific probabilities from several countries together. Same periods, same dates.
- **Slow slip** (`slowslip`). In one region, faults also move slowly, over days or weeks, without shaking that people feel. Does the ground movement of the last slow event help to forecast the wait for the next one? This test is not about damaging earthquakes. Counted: from late January 2027. Judged in December 2028, 2030 and 2032, or later if there are too few events.

A test is decided at the first of its dates that gives a clear answer, except `official` and `world`, where only the last date decides. Any of the six may end without an answer.

## How the results will be told

- **All together.** Whoever reports one result gives the state of all six beside it: passed, failed, undecided and void.
- **Shared earthquakes.** `ocean` and `repeats` use the same earthquakes on the same faults. `official` is a part of `world`. An earthquake counted in `reach` may also count in `official` or `world`. Agreement between these tests is not separate evidence.
- **Opening.** The contents are not published here. They will be opened with the results, or earlier.
- These six are the tests listed here. The list makes no statement about any other work.

## How to check a file

Compute the fingerprint of an opened file and compare it with the one in `MANIFEST.md`:

| System | Command |
|---|---|
| macOS | `shasum -a 256 FILE` |
| Linux | `sha256sum FILE` |
| Windows | `certutil -hashfile FILE SHA256` |

To check all opened files at once on macOS or Linux, put them in one folder under the names of the list and run `sh verify.sh FOLDER`. Files that are not there are named, not counted as errors.

Some entries are themselves lists of files. Check the list first, then the files that it names: in the folder of that test, run `shasum -a 256 -c LIST` or `sha256sum -c LIST`.
