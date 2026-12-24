// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an integer value range.
class const HttpRouteHeaderMatchIntegerRangeResponseNetworkservicesV1beta1({
  /// End of the range (exclusive)
  required final pulumi.Input<int> end,

  /// Start of the range (inclusive)
  required final pulumi.Input<int> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeInt),
      start: pulumi.decodeInput(map['start'], pulumi.decodeInt),
    );
  }
}
