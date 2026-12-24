// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity for the connected cluster.
class ConnectedClusterIdentityResponse {
  /// The principal id of connected cluster identity. This property will only be provided for a system assigned identity.
  final pulumi.Input<String> principalId;

  /// The tenant id associated with the connected cluster. This property will only be provided for a system assigned identity.
  final pulumi.Input<String> tenantId;

  /// The type of identity used for the connected cluster. The type 'SystemAssigned, includes a system created identity. The type 'None' means no identity is assigned to the connected cluster.
  final pulumi.Input<String> type;

  /// Creates a new [ConnectedClusterIdentityResponse].
  /// [principalId] The principal id of connected cluster identity. This property will only be provided for a system assigned identity.
  /// [tenantId] The tenant id associated with the connected cluster. This property will only be provided for a system assigned identity.
  /// [type] The type of identity used for the connected cluster. The type 'SystemAssigned, includes a system created identity. The type 'None' means no identity is assigned to the connected cluster.
  new({
    required this.principalId,
    required this.tenantId,
    pulumi.Input<String>? type,
  }) : type = type ?? pulumi.Input.fromValue('SystemAssigned');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
