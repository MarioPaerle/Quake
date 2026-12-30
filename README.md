# Fingerprints of six earthquake forecast tests

**These are statistical tests, NOT earthquake warnings.** Nothing here says that an earthquake is coming, or that a place is safe. For safety, follow your national or regional earthquake agency and civil protection authority.

## What this is

A forecast is tested most fairly if its rules were fixed before the earthquakes happened. This repository holds the fingerprints of six such tests. The first hour that can count is 31 December 2026, 15:00 UTC: two tests count some or all of their days in the local time of one country, where 2027 begins at that hour. This list has to be public before then.

A fingerprint (SHA-256) is a string of 64 characters computed from a file. Change one letter and it changes completely; nobody knows a way to make a different file with the same one. So a file shown later with a fingerprint listed here is the same file, unchanged.

It does not show that a test is well made, that a forecast is right, or who wrote it. It also does not show *when* the file was written. Commit dates prove nothing, because their author can set them. What counts is a dated copy of this list kept by somebody else, such as a web archive, or an independent time stamp.

## The six tests

The years are the periods in which events are counted, not times of higher danger. Regions are not named, so that nobody reads them as a warning; they are in the hashed files.

- **Deadly earthquakes** (`reach`). Does a rule that uses only earlier earthquakes cover more of the deadly earthquakes than the best fixed map, when both may mark the same small share of people and time? The marks are worked out years afterwards; no alarm is sent to anybody. Counted: 2027 to 2032. Judged from July 2029, 2031 and 2033.
- **Ocean faults** (`ocean`). On fast faults under the oceans, does a "clock", in which a place that broke recovers slowly, forecast earthquakes better than constant rates? Counted: 2027 to 2035. Judged from July 2030, 2033 and 2036.
- **Early repeats** (`repeats`). On the same faults, do earthquakes return to the same place after a short time less often than chance would have it? Counted: pairs whose second earthquake falls in 2027 to 2035; the first may be older, back to mid-2023. A first reading in July 2030 is too early for a verdict; judged from July 2033 and 2036.
- **Official probabilities** (`official`). In one country, a public body gives probabilities of future earthquakes that rise with the time since the last one. We turned them into one number for each zone. Do these fit the coming years better than constant rates? This does not judge that body. Counted: 2027 to 2046. Decided only in 2050, because reports about an earthquake are accepted for three years after it; progress reports from 2035 and 2040.
- **Published probabilities, several countries** (`world`). The same question for official and scientific probabilities together. Same periods, same dates.
- **Slow slip** (`slowslip`). In one region, faults also move slowly, over days or weeks, and nobody feels it. Does the ground movement of the last slow event help to forecast the wait for the next? Counted: from late January 2027. Judged from January 2029, 2031 and 2033.

A test is decided at the first of its dates that gives a clear answer, except `official` and `world`, where only the last date decides. Any of the six may end without an answer.

The files named `forecast_(date).json` in the list belong to `slowslip`. They are about this slow movement, which nobody feels, not about coming earthquakes.

## How to read the results

- **All together.** By the rules, whoever quotes one result gives the state of all six: passed, failed, neither (see the next point), undecided, void or still running.
- **The words.** The rules of each test fix the words its result can have. The result is always quoted in those words, with the sentences the rules attach to them. Only three answers are called neither passed nor failed, and they are quoted whole: "neither pure forecast fits: a mix is favoured" (`official`, `world`); "the clock helps" when the program adds that the published clock is excluded (`world`; "the clock" is the forecast whose chances rise with waiting time); and "confirmed but small" (`reach`), which ends that test. A sentence added to any other answer never turns a failure into something else.
- **What a pass means.** A forecast did better than the rival named in its rules or, in `repeats`, a count came out lower than chance would predict. A pass does not show why. In several tests, among them `reach`, `ocean`, `world` and `slowslip`, something simpler than the idea described can also give a pass.
- **Luck.** Even without any real effect, at least one of six would give a favourable answer by chance (a pass, or one of the three answers just named) in about one case in five by our main estimates, and in about one in two by the harshest figures in our rules. Both figures treat the tests as independent, although some share earthquakes.
- **Shared earthquakes.** `ocean` and `repeats` use the same ones. `official` is a part of `world`. `reach` may share some with `official` and `world`. Agreement between these is not separate evidence.
- **Opening.** The files are still closed, except `repeats-v1.list`. The files of a test will be opened before or with its first result, and anything left out will be named. Until then this list proves nothing about them. If a test is never opened, or its result is never reported, count it as not passed.
- **Other work.** The project also runs other forecasts. They are not in this list and never count among the six, and none of their results will be presented as a result of this list.

## How to check a file

Compare its fingerprint with the one in `MANIFEST.md`: `shasum -a 256 FILE` (macOS), `sha256sum FILE` (Linux), `certutil -hashfile FILE SHA256` (Windows).

For many files, put them in one folder under the names given in the list and run `sh verify.sh FOLDER`. Missing files are named but not counted as errors. Files under other names are not checked. If an entry is itself a list, check it first in the same way; then run `sha256sum -c LIST` or `shasum -a 256 -c LIST` in the folder of that test.

## Contact

This list is kept by the owner of this repository. Questions and reports of errors: open an issue here. Fingerprints already listed are not changed; additions come in later lists.
