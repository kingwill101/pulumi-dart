// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detail of a user.
class const UserSetResponse({
  /// The description of the user.
  final pulumi.Input<String?>? description,

  /// The object id of the user.
  final pulumi.Input<String?>? id,

  /// The value indicating whether the user is a backup fallback approver
  final pulumi.Input<bool?>? isBackup,

  /// The type of user.
  final pulumi.Input<String?>? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'isBackup': ?isBackup,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isBackup: pulumi.decodeOptionalInput(map['isBackup'], pulumi.decodeBool),
      userType: pulumi.decodeOptionalInput(
        map['userType'],
        pulumi.decodeString,
      ),
    );
  }
}
