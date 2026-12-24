import 'package:pulumi/pulumi.dart' as pulumi;

/// Requests are randomly selected.
class const GoogleCloudAiplatformV1beta1SamplingStrategyRandomSampleConfig({
  /// Sample rate (0, 1]
  final pulumi.Input<double?>? sampleRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sampleRate': ?sampleRate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sampleRate: pulumi.decodeOptionalInput(
        map['sampleRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
