import 'audio_stats.dart';

abstract interface class RecordingStats {
  AudioStats get audioStats;
  int get numBytesRecorded;
  Duration get recordedDuration;
}
