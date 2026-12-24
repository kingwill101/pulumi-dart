// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsRegoMetadataListResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> data,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Unique Rego import path in the form metadata.\n\n, with one alphanumeric or underscore segment. Reference it as data.\n\n.
  required final pulumi.Input<String> importPath,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'data': data,
      'id': id,
      'importPath': importPath,
      'name': name,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      importPath: pulumi.decodeInput(map['importPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
