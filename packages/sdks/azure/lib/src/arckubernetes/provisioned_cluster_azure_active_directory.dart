// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProvisionedClusterAzureActiveDirectory({
  /// A list of IDs of Microsoft Entra ID Groups. All members of the specified Microsoft Entra ID Groups have the cluster administrator access to the Kubernetes cluster.
  final pulumi.Input<List<String>?>? adminGroupObjectIds,

  /// Whether to enable Azure RBAC for Kubernetes authorization. Defaults to `false`.
  final pulumi.Input<bool?>? azureRbacEnabled,

  /// The Tenant ID to use for authentication. If not specified, the Tenant of the Arc Kubernetes Cluster will be used.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminGroupObjectIds': ?adminGroupObjectIds,
      'azureRbacEnabled': ?azureRbacEnabled,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroupObjectIds: pulumi.decodeOptionalInput(
        map['adminGroupObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureRbacEnabled: pulumi.decodeOptionalInput(
        map['azureRbacEnabled'],
        pulumi.decodeBool,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
