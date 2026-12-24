// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsRegoMetadata resources.
class const ZeroTrustCwsRegoMetadataState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? data,

  /// Unique Rego import path in the form metadata.\n\n, with one alphanumeric or underscore segment. Reference it as data.\n\n.
  final pulumi.Input<String?>? importPath,

  /// Name of the rego metadata document (unique per account)
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'data': ?data,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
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
