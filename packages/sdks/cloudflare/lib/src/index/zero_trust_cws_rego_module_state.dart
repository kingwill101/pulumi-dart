// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsRegoModule resources.
class const ZeroTrustCwsRegoModuleState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Name of the Rego module (unique per account)
  final pulumi.Input<String?>? name,

  /// Dotted path derived from rego_source. Begins with lib. and is unique per account.
  final pulumi.Input<String?>? packagePath,

  /// Library Rego source with a package beginning with "lib." Maximum 16384 UTF-8 bytes.
  final pulumi.Input<String?>? regoSource,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'name': ?name,
      'packagePath': ?packagePath,
      'regoSource': ?regoSource,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        pulumi.decodeString,
      ),
      regoSource: pulumi.decodeOptionalInput(
        map['regoSource'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
