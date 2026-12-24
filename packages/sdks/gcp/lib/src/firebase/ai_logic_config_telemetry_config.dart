// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiLogicConfigTelemetryConfig({
  /// The current monitoring mode used for this project.
  /// Possible values:
  /// NONE
  /// ALL
  final pulumi.Input<String?>? mode,

  /// The percentage of requests to be sampled, expressed as a fraction
  /// in the range (0,1]. Note that the actual sampling rate may be lower than
  /// the specified value if the system is overloaded. Default is 1.0.
  final pulumi.Input<double?>? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'samplingRate': ?samplingRate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
