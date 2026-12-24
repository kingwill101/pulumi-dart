// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsPoliciesResult({
  required final pulumi.Input<String> createdAt,

  /// Optional free-form description.
  required final pulumi.Input<String> description,

  /// Non-function rule declared in rego*source. Evaluation uses data.\n\n*path&gt;.\n\n.
  required final pulumi.Input<String> entrypoint,

  /// Filter expression that determines whether this policy applies. Maximum 4096 UTF-8 bytes.
  required final pulumi.Input<String> filter,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Human-readable name; unique per account
  required final pulumi.Input<String> name,

  /// Dotted path derived from rego_source. Begins with policy. and is unique per account.
  required final pulumi.Input<String> packagePath,

  /// Inline Rego source with a package beginning with "policy." Maximum 16384 UTF-8 bytes.
  required final pulumi.Input<String> regoSource,

  /// Tags attached to this policy
  required final pulumi.Input<Map<String, String>> tags,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'entrypoint': entrypoint,
      'filter': filter,
      'id': id,
      'name': name,
      'packagePath': packagePath,
      'regoSource': regoSource,
      'tags': tags,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      entrypoint: pulumi.decodeInput(map['entrypoint'], pulumi.decodeString),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packagePath: pulumi.decodeInput(map['packagePath'], pulumi.decodeString),
      regoSource: pulumi.decodeInput(map['regoSource'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
