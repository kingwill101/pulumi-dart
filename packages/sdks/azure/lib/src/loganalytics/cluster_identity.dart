// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIdentity({
  /// A list of User Assigned Managed Identity IDs to be assigned to this Windows Web App Slot. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This is required when `type` is set to `UserAssigned`.
  final pulumi.Input<List<String>?>? identityIds,

  /// The Principal ID associated with this Managed Service Identity.
  final pulumi.Input<String?>? principalId,

  /// The Tenant ID associated with this Managed Service Identity.
  final pulumi.Input<String?>? tenantId,

  /// Specifies the type of Managed Service Identity that should be configured on this Log Analytics Cluster. Possible values are `SystemAssigned` and `UserAssigned`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The assigned `principalId` and `tenantId` can be retrieved after the identity `type` has been set to `SystemAssigned` and the Log Analytics Cluster has been created. More details are available below.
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
