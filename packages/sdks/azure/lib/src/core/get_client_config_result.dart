// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClientConfig.
class const GetClientConfigResult({
  /// is set to the Azure Client ID (Application Object ID).
  final String? clientId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// is set to the Azure Object ID.
  final String? objectId,

  /// is set to the Azure Subscription ID.
  final String? subscriptionId,

  /// is set to the Azure Tenant ID.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'id': ?id,
      'objectId': ?objectId,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
