// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An array of administrator user identities
class const DedicatedCapacityAdministratorsResponse({
  /// An array of administrator user identities.
  final pulumi.Input<List<String>?>? members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'members': ?members};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
