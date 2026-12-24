// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsPolicy resources.
class const ZeroTrustCwsPolicyState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// Non-function rule declared in rego*source. Evaluation uses data.\n\n*path&gt;.\n\n.
  final pulumi.Input<String?>? entrypoint,

  /// Filter expression that determines whether this policy applies. Maximum 4096 UTF-8 bytes.
  final pulumi.Input<String?>? filter,

  /// Name of the policy
  final pulumi.Input<String?>? name,

  /// Dotted path derived from rego_source. Begins with policy. and is unique per account.
  final pulumi.Input<String?>? packagePath,

  /// Inline Rego source with a package beginning with "policy." Maximum 16384 UTF-8 bytes.
  final pulumi.Input<String?>? regoSource,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'entrypoint': ?entrypoint,
      'filter': ?filter,
      'name': ?name,
      'packagePath': ?packagePath,
      'regoSource': ?regoSource,
      'tags': ?tags,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeOptionalInput(
        map['packagePath'],
        pulumi.decodeString,
      ),
      regoSource: pulumi.decodeOptionalInput(
        map['regoSource'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
