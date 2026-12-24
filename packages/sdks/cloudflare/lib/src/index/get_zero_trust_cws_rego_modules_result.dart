// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsRegoModulesResult({
  required final pulumi.Input<String> createdAt,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,

  /// Dotted path derived from rego_source. Begins with lib. and is unique per account.
  required final pulumi.Input<String> packagePath,

  /// Library Rego source with a package beginning with "lib." Maximum 16384 UTF-8 bytes.
  required final pulumi.Input<String> regoSource,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'packagePath': packagePath,
      'regoSource': regoSource,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeInput(map['packagePath'], pulumi.decodeString),
      regoSource: pulumi.decodeInput(map['regoSource'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
