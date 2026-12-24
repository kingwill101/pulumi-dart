// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description-tagged IP ranges for the router to advertise.
class const RouterAdvertisedIpRangeComputeBeta({
  /// User-specified description for the IP range.
  final pulumi.Input<String?>? description,

  /// The IP range to advertise. The value must be a CIDR-formatted string.
  final pulumi.Input<String?>? range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'range': ?range};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      range: pulumi.decodeOptionalInput(map['range'], pulumi.decodeString),
    );
  }
}
