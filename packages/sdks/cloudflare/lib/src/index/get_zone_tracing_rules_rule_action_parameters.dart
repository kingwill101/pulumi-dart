import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZoneTracingRulesRuleActionParameters({
  /// The ratio of requests sampled for tracing, from 0 to 1.
  required final pulumi.Input<double> samplingRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'samplingRatio': samplingRatio};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      samplingRatio: pulumi.decodeInput(
        map['samplingRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
