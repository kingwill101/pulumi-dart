// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an integer value range.
class const HttpRouteHeaderMatchIntegerRangeNetworkservicesV1beta1({
  /// End of the range (exclusive)
  final pulumi.Input<int?>? end,

  /// Start of the range (inclusive)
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
