// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DirectoryRole resources.
class const DirectoryRoleState({
  /// The description of the directory role.
  final pulumi.Input<String?>? description,

  /// The display name of the directory role to activate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? displayName,

  /// The object ID of the directory role.
  final pulumi.Input<String?>? objectId,

  /// The object ID of the role template from which to activate the directory role. Changing this forces a new resource to be created.
  ///
  /// &gt; Either `displayName` or `templateId` must be specified.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'objectId': ?objectId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
