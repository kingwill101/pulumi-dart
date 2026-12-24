// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AAD Profile specifies attributes for Azure Active Directory integration.
class const AadProfileResponse({
  /// The list of AAD group object IDs that will have admin role of the cluster.
  final pulumi.Input<List<String>?>? adminGroupObjectIDs,

  /// Whether to enable Azure RBAC for Kubernetes authorization.
  final pulumi.Input<bool?>? enableAzureRBAC,

  /// The AAD tenant ID to use for authentication. If not specified, will use the tenant of the deployment subscription.
  final pulumi.Input<String?>? tenantID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminGroupObjectIDs': ?adminGroupObjectIDs,
      'enableAzureRBAC': ?enableAzureRBAC,
      'tenantID': ?tenantID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroupObjectIDs: pulumi.decodeOptionalInput(
        map['adminGroupObjectIDs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableAzureRBAC: pulumi.decodeOptionalInput(
        map['enableAzureRBAC'],
        pulumi.decodeBool,
      ),
      tenantID: pulumi.decodeOptionalInput(
        map['tenantID'],
        pulumi.decodeString,
      ),
    );
  }
}
