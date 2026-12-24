// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The user object receiver value.
class const UserObjectReceiverValueResponse({
  /// user object ids.
  final pulumi.Input<List<String>?>? userObjectIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'userObjectIds': ?userObjectIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userObjectIds: pulumi.decodeOptionalInput(
        map['userObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
