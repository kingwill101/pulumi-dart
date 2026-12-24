// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTenantAccess({
  /// Should the access to the management API be enabled?
  required final pulumi.Input<bool> enabled,

  /// Primary access key for the tenant access information contract.
  final pulumi.Input<String?>? primaryKey,

  /// Secondary access key for the tenant access information contract.
  final pulumi.Input<String?>? secondaryKey,

  /// The identifier for the tenant access information contract.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'primaryKey': ?primaryKey,
      'secondaryKey': ?secondaryKey,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
