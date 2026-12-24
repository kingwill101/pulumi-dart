// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Qos Traffic Profiler Port range properties.
class const QosPortRangeResponse({
  /// Qos Port Range end.
  final pulumi.Input<int?>? end,

  /// Qos Port Range start.
  final pulumi.Input<int?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': ?end, 'start': ?start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeInt),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeInt),
    );
  }
}
