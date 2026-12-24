// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConstraint.
class const GetConstraintResult({
  final String? acceptLanguage,

  /// Description of the constraint.
  final String? description,
  final String? id,

  /// Owner of the constraint.
  final String? owner,

  /// Constraint parameters in JSON format.
  final String? parameters,

  /// Portfolio identifier.
  final String? portfolioId,

  /// Product identifier.
  final String? productId,
  final String? region,

  /// Constraint status.
  final String? status,

  /// Type of constraint. Valid values are `LAUNCH`, `NOTIFICATION`, `RESOURCE_UPDATE`, `STACKSET`, and `TEMPLATE`.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'description': ?description,
      'id': ?id,
      'owner': ?owner,
      'parameters': ?parameters,
      'portfolioId': ?portfolioId,
      'productId': ?productId,
      'region': ?region,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptional(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(map['parameters'], pulumi.decodeString),
      portfolioId: pulumi.decodeOptional(
        map['portfolioId'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
