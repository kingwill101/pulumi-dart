// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WireGroupWireWireProperty({
  /// The unmetered bandwidth setting.
  final pulumi.Input<int?>? bandwidthUnmetered,

  /// Response when a fault is detected in a pseudowire:
  /// NONE: default.
  /// DISABLE_PORT: set the port line protocol down when inline probes detect a fault. This setting is only permitted on port mode pseudowires.
  final pulumi.Input<String?>? faultResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthUnmetered': ?bandwidthUnmetered,
      'faultResponse': ?faultResponse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthUnmetered: pulumi.decodeOptionalInput(
        map['bandwidthUnmetered'],
        pulumi.decodeInt,
      ),
      faultResponse: pulumi.decodeOptionalInput(
        map['faultResponse'],
        pulumi.decodeString,
      ),
    );
  }
}
