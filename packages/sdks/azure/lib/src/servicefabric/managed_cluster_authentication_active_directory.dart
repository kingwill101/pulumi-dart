// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedClusterAuthenticationActiveDirectory({
  /// The ID of the Client Application.
  required final pulumi.Input<String> clientApplicationId,

  /// The ID of the Cluster Application.
  required final pulumi.Input<String> clusterApplicationId,

  /// The ID of the Tenant.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientApplicationId': clientApplicationId,
      'clusterApplicationId': clusterApplicationId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientApplicationId: pulumi.decodeInput(
        map['clientApplicationId'],
        pulumi.decodeString,
      ),
      clusterApplicationId: pulumi.decodeInput(
        map['clusterApplicationId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
