// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAzureActiveDirectory({
  /// The Azure Active Directory Client ID which should be used for the Client Application.
  required final pulumi.Input<String> clientApplicationId,

  /// The Azure Active Directory Cluster Application ID.
  required final pulumi.Input<String> clusterApplicationId,

  /// The Azure Active Directory Tenant ID.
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
