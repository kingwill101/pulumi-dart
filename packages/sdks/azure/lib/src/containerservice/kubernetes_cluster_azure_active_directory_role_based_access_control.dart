// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterAzureActiveDirectoryRoleBasedAccessControl({
  /// A list of Object IDs of Azure Active Directory Groups which should have Admin Role on the Cluster.
  final pulumi.Input<List<String>?>? adminGroupObjectIds,

  /// Is Role Based Access Control based on Azure AD enabled?
  final pulumi.Input<bool?>? azureRbacEnabled,

  /// The Tenant ID used for Azure Active Directory Application. If this isn't specified the Tenant ID of the current Subscription is used.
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
