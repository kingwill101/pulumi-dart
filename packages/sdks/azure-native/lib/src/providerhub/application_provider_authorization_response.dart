// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationProviderAuthorizationResponse({
  /// The managed by role definition ID for the application.
  final pulumi.Input<String?>? managedByRoleDefinitionId,

  /// The role definition ID for the application.
  final pulumi.Input<String?>? roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedByRoleDefinitionId': ?managedByRoleDefinitionId,
      'roleDefinitionId': ?roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedByRoleDefinitionId: pulumi.decodeOptionalInput(
        map['managedByRoleDefinitionId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
