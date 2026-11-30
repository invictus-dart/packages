import '../common.dart';

abstract interface class OutputOptions {
  Future<Duration> getDurationLimit();
  Future<int> getFileSizeLimit();
  Future<Location?> getLocation();
}
