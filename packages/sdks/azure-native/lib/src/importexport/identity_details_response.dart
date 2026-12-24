// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the identity properties.
class IdentityDetailsResponse {
  /// Specifies the principal id for the identity for the job.
  final pulumi.Input<String> principalId;

  /// Specifies the tenant id for the identity for the job.
  final pulumi.Input<String> tenantId;

  /// The type of identity
  final pulumi.Input<String?>? type;

  /// Creates a new [IdentityDetailsResponse].
  /// [principalId] Specifies the principal id for the identity for the job.
  /// [tenantId] Specifies the tenant id for the identity for the job.
  /// [type] The type of identity
  new({
    required this.principalId,
    required this.tenantId,
    pulumi.Input<String?>? type,
  }) : type = type ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
