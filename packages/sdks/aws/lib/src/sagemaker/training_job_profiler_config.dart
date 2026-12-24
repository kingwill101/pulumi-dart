// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobProfilerConfig({
  /// Whether to disable the profiler.
  final pulumi.Input<bool?>? disableProfiler,

  /// Time interval in milliseconds for capturing system metrics. Valid values: `100`, `200`, `500`, `1000`, `5000`, `60000`.
  final pulumi.Input<int?>? profilingIntervalInMilliseconds,

  /// Map of profiling parameters. Maximum of 20 entries.
  final pulumi.Input<Map<String, String>?>? profilingParameters,

  /// S3 URI where profiler output is stored.
  final pulumi.Input<String?>? s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableProfiler': ?disableProfiler,
      'profilingIntervalInMilliseconds': ?profilingIntervalInMilliseconds,
      'profilingParameters': ?profilingParameters,
      's3OutputPath': ?s3OutputPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableProfiler: pulumi.decodeOptionalInput(
        map['disableProfiler'],
        pulumi.decodeBool,
      ),
      profilingIntervalInMilliseconds: pulumi.decodeOptionalInput(
        map['profilingIntervalInMilliseconds'],
        pulumi.decodeInt,
      ),
      profilingParameters: pulumi.decodeOptionalInput(
        map['profilingParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      s3OutputPath: pulumi.decodeOptionalInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
