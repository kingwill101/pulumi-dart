// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterAzureActiveDirectoryRoleBasedAccessControl({
  /// A list of Object IDs of Azure Active Directory Groups which should have Admin Role on the Cluster.
  required final pulumi.Input<List<String>> adminGroupObjectIds,

  /// Is Role Based Access Control based on Azure AD enabled?
  required final pulumi.Input<bool> azureRbacEnabled,

  /// The Tenant ID of the System Assigned Managed Service Identity that is configured on this Kubernetes Cluster.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminGroupObjectIds': adminGroupObjectIds,
      'azureRbacEnabled': azureRbacEnabled,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroupObjectIds: pulumi.decodeInput(
        map['adminGroupObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureRbacEnabled: pulumi.decodeInput(
        map['azureRbacEnabled'],
        pulumi.decodeBool,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
