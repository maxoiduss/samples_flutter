class Statistic {
  Statistic({
    this.allSessionsDuration = Duration.zero,
    this.lastSessionsDuration = Duration.zero,
    this.tapsCount = 0})
    : lastSessionsStartTime = DateTime.now();

  Duration allSessionsDuration;
  Duration lastSessionsDuration;
  DateTime lastSessionsStartTime;
  int tapsCount;

  Statistic clone() => Statistic(
    allSessionsDuration: this.allSessionsDuration,
    lastSessionsDuration: this.lastSessionsDuration,
    tapsCount: this.tapsCount
  )..lastSessionsStartTime = this.lastSessionsStartTime;

  @override String toString() => " last: ${lastSessionsDuration}, taps: ${tapsCount}";
}