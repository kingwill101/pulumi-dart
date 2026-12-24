// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceTenantAccess({
  /// Is access to the Management API enabled (presumably "for this Tenant")?
  required final pulumi.Input<bool> enabled,

  /// Primary access key for the tenant access information contract.
  required final pulumi.Input<String> primaryKey,

  /// Secondary access key for the tenant access information contract.
  required final pulumi.Input<String> secondaryKey,

  /// The ID of the Tenant which has access to this API Management instance.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'primaryKey': primaryKey,
      'secondaryKey': secondaryKey,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      primaryKey: pulumi.decodeInput(map['primaryKey'], pulumi.decodeString),
      secondaryKey: pulumi.decodeInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
