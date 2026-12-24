// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ip address range.
class const IpAddressRangeResponse({
  /// The IP address range.
  final pulumi.Input<String?>? addressRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressRange': ?addressRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressRange: pulumi.decodeOptionalInput(
        map['addressRange'],
        pulumi.decodeString,
      ),
    );
  }
}
