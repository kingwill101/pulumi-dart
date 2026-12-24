// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a tenant managing the subscription.
class const ManagedByTenantResponse({
  /// The tenant ID of the managing tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tenantId': ?tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
