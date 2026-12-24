// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterServicePrincipal({
  /// The Client ID of the user-defined Managed Identity assigned to the Kubelets.
  required final pulumi.Input<String> clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': clientId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
    );
  }
}
