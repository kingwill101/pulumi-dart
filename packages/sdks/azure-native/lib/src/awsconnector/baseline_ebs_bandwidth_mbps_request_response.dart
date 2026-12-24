import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of BaselineEbsBandwidthMbpsRequest
class const BaselineEbsBandwidthMbpsRequestResponse({
  /// The maximum value in Mbps.
  final pulumi.Input<int?>? max,

  /// The minimum value in Mbps.
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
