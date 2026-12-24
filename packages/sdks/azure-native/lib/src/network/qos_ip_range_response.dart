// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Qos Traffic Profiler IP Range properties.
class const QosIpRangeResponse({
  /// End IP Address.
  final pulumi.Input<String?>? endIP,

  /// Start IP Address.
  final pulumi.Input<String?>? startIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endIP': ?endIP, 'startIP': ?startIP};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIP: pulumi.decodeOptionalInput(map['endIP'], pulumi.decodeString),
      startIP: pulumi.decodeOptionalInput(map['startIP'], pulumi.decodeString),
    );
  }
}
