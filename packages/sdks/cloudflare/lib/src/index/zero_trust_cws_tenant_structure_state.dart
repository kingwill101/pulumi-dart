// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsTenantStructure resources.
class const ZeroTrustCwsTenantStructureState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,

  /// Platform this structure models. Immutable after creation.
  /// Available values: "aws", "cloudflare".
  final pulumi.Input<String?>? application,
  final pulumi.Input<String?>? createdAt,

  /// Optional unique Rego mount path in the form tenant.\n\n.\n\n; application must match. Omit to leave unmounted.
  final pulumi.Input<String?>? importPath,

  /// Human-readable name; unique per account
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'application': ?application,
      'createdAt': ?createdAt,
      'importPath': ?importPath,
      'name': ?name,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      application: pulumi.decodeOptionalInput(
        map['application'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      importPath: pulumi.decodeOptionalInput(
        map['importPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
