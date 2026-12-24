// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefinitionAuthorization({
  /// Specifies a role definition identifier for the provider. This role will define all the permissions that the provider must have on the managed application's container resource group. This role definition cannot have permission to delete the resource group.
  required final pulumi.Input<String> roleDefinitionId,

  /// Specifies a service principal identifier for the provider. This is the identity that the provider will use to call ARM to manage the managed application resources.
  required final pulumi.Input<String> servicePrincipalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleDefinitionId': roleDefinitionId,
      'servicePrincipalId': servicePrincipalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
    );
  }
}
