// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AADProfile specifies attributes for Azure Active Directory integration. For more details see [managed AAD on AKS](https://docs.microsoft.com/azure/aks/managed-aad).
class const ManagedClusterAADProfileResponse({
  /// The list of AAD group object IDs that will have admin role of the cluster.
  final pulumi.Input<List<String>?>? adminGroupObjectIDs,

  /// (DEPRECATED) The client AAD application ID. Learn more at https://aka.ms/aks/aad-legacy.
  final pulumi.Input<String?>? clientAppID,

  /// Whether to enable Azure RBAC for Kubernetes authorization.
  final pulumi.Input<bool?>? enableAzureRBAC,

  /// Whether to enable managed AAD.
  final pulumi.Input<bool?>? managed,

  /// (DEPRECATED) The server AAD application ID. Learn more at https://aka.ms/aks/aad-legacy.
  final pulumi.Input<String?>? serverAppID,

  /// (DEPRECATED) The server AAD application secret. Learn more at https://aka.ms/aks/aad-legacy.
  final pulumi.Input<String?>? serverAppSecret,

  /// The AAD tenant ID to use for authentication. If not specified, will use the tenant of the deployment subscription.
  final pulumi.Input<String?>? tenantID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminGroupObjectIDs': ?adminGroupObjectIDs,
      'clientAppID': ?clientAppID,
      'enableAzureRBAC': ?enableAzureRBAC,
      'managed': ?managed,
      'serverAppID': ?serverAppID,
      'serverAppSecret': ?serverAppSecret,
      'tenantID': ?tenantID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroupObjectIDs: pulumi.decodeOptionalInput(
        map['adminGroupObjectIDs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientAppID: pulumi.decodeOptionalInput(
        map['clientAppID'],
        pulumi.decodeString,
      ),
      enableAzureRBAC: pulumi.decodeOptionalInput(
        map['enableAzureRBAC'],
        pulumi.decodeBool,
      ),
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
      serverAppID: pulumi.decodeOptionalInput(
        map['serverAppID'],
        pulumi.decodeString,
      ),
      serverAppSecret: pulumi.decodeOptionalInput(
        map['serverAppSecret'],
        pulumi.decodeString,
      ),
      tenantID: pulumi.decodeOptionalInput(
        map['tenantID'],
        pulumi.decodeString,
      ),
    );
  }
}
