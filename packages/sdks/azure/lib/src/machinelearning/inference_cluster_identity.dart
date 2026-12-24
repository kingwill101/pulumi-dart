// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceClusterIdentity({
  /// Specifies a list of User Assigned Managed Identity IDs to be assigned to this Machine Learning Inference Cluster. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is required when `type` is set to `UserAssigned` or `SystemAssigned, UserAssigned`.
  final pulumi.Input<List<String>?>? identityIds,

  /// The Principal ID for the Service Principal associated with the Managed Service Identity of this Machine Learning Inference Cluster.
  final pulumi.Input<String?>? principalId,

  /// The Tenant ID for the Service Principal associated with the Managed Service Identity of this Machine Learning Inference Cluster.
  final pulumi.Input<String?>? tenantId,

  /// Specifies the type of Managed Service Identity that should be configured on this Machine Learning Inference Cluster. Possible values are `SystemAssigned`, `UserAssigned`, `SystemAssigned, UserAssigned` (to enable both). Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityIds': ?identityIds,
      'principalId': ?principalId,
      'tenantId': ?tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityIds: pulumi.decodeOptionalInput(
        map['identityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
