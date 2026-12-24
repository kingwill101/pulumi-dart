// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDirectoryRolesRole({
  /// The description of the directory role.
  required final pulumi.Input<String> description,

  /// The display name of the directory role.
  required final pulumi.Input<String> displayName,

  /// The object ID of the directory role.
  required final pulumi.Input<String> objectId,

  /// The template ID of the directory role.
  required final pulumi.Input<String> templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'objectId': objectId,
      'templateId': templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
    );
  }
}
