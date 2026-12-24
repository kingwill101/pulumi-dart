// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AppRoleAssignment resources.
class const AppRoleAssignmentState({
  /// The ID of the app role to be assigned, or the default role ID `00000000-0000-0000-0000-000000000000`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appRoleId,

  /// The display name of the principal to which the app role is assigned.
  final pulumi.Input<String?>? principalDisplayName,

  /// The object ID of the user, group or service principal to be assigned this app role. Supported object types are Users, Groups or Service Principals. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? principalObjectId,

  /// The object type of the principal to which the app role is assigned.
  final pulumi.Input<String?>? principalType,

  /// The display name of the application representing the resource.
  final pulumi.Input<String?>? resourceDisplayName,

  /// The object ID of the service principal representing the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appRoleId': ?appRoleId,
      'principalDisplayName': ?principalDisplayName,
      'principalObjectId': ?principalObjectId,
      'principalType': ?principalType,
      'resourceDisplayName': ?resourceDisplayName,
      'resourceObjectId': ?resourceObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appRoleId: pulumi.decodeOptionalInput(
        map['appRoleId'],
        pulumi.decodeString,
      ),
      principalDisplayName: pulumi.decodeOptionalInput(
        map['principalDisplayName'],
        pulumi.decodeString,
      ),
      principalObjectId: pulumi.decodeOptionalInput(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      resourceDisplayName: pulumi.decodeOptionalInput(
        map['resourceDisplayName'],
        pulumi.decodeString,
      ),
      resourceObjectId: pulumi.decodeOptionalInput(
        map['resourceObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
