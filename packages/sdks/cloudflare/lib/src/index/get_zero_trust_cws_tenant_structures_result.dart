// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsTenantStructuresResult({
  /// Platform this structure models. Immutable after creation; determines valid node kinds and identifier formats.
  /// Available values: "aws", "cloudflare".
  required final pulumi.Input<String> application,
  required final pulumi.Input<String> createdAt,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Optional unique Rego mount path in the form tenant.\n\n.\n\n. The application segment must match application; omitted when unmounted.
  required final pulumi.Input<String> importPath,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'application': application,
      'createdAt': createdAt,
      'id': id,
      'importPath': importPath,
      'name': name,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeInput(map['application'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      importPath: pulumi.decodeInput(map['importPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
