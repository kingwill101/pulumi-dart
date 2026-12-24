// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_client_permissions.dart';

class const TenantClient({
  /// Configuration related to restricting a user's ability to affect their account.
  /// Structure is documented below.
  final pulumi.Input<TenantClientPermissions?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            TenantClientPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        TenantClientPermissions.fromMap,
      ),
    );
  }
}
