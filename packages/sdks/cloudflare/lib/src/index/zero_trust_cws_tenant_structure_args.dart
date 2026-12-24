// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_tenant_structure_zero_trust_cws_tenant_structure_args_doc}
/// The set of arguments for ZeroTrustCwsTenantStructure.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_tenant_structure_zero_trust_cws_tenant_structure_args_doc}
class const ZeroTrustCwsTenantStructureArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Platform this structure models. Immutable after creation.
  /// Available values: "aws", "cloudflare".
  required final pulumi.Input<String> application,

  /// Optional unique Rego mount path in the form tenant.\n\n.\n\n; application must match. Omit to leave unmounted.
  final pulumi.Input<String?>? importPath,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'application': application,
      'importPath': ?importPath,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      application: pulumi.decodeInput(map['application'], pulumi.decodeString),
      importPath: pulumi.decodeOptionalInput(
        map['importPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
