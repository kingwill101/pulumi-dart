// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppAuthorizationConnectionTenant({
  /// Display name of the tenant.
  required final pulumi.Input<String> tenantDisplayName,

  /// ID of the application tenant.
  required final pulumi.Input<String> tenantIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tenantDisplayName': tenantDisplayName,
      'tenantIdentifier': tenantIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantDisplayName: pulumi.decodeInput(
        map['tenantDisplayName'],
        pulumi.decodeString,
      ),
      tenantIdentifier: pulumi.decodeInput(
        map['tenantIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
