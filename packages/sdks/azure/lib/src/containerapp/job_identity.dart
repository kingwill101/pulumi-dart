// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobIdentity({
  /// A list of Managed Identity IDs to assign to the Container App Job.
  final pulumi.Input<List<String>?>? identityIds,

  /// The Principal ID associated with this Managed Service Identity.
  final pulumi.Input<String?>? principalId,

  /// The Tenant ID associated with this Managed Service Identity.
  final pulumi.Input<String?>? tenantId,

  /// The type of identity used for the Container App Job. Possible values are `SystemAssigned`, `UserAssigned` and `None`.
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
