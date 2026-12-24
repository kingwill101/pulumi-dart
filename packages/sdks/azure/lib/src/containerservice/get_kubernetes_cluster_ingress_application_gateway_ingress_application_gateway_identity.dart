// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterIngressApplicationGatewayIngressApplicationGatewayIdentity({
  /// The Client ID of the user-defined Managed Identity assigned to the Kubelets.
  required final pulumi.Input<String> clientId,

  /// The Object ID of the user-defined Managed Identity assigned to the Kubelets.
  required final pulumi.Input<String> objectId,

  /// The ID of the User Assigned Identity assigned to the Kubelets.
  required final pulumi.Input<String> userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'objectId': objectId,
      'userAssignedIdentityId': userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      userAssignedIdentityId: pulumi.decodeInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
