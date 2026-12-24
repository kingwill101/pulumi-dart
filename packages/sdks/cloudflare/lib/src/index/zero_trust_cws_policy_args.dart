// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_policy_zero_trust_cws_policy_args_doc}
/// The set of arguments for ZeroTrustCwsPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_policy_zero_trust_cws_policy_args_doc}
class const ZeroTrustCwsPolicyArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// Non-function rule declared in rego*source. Evaluation uses data.\n\n*path&gt;.\n\n.
  required final pulumi.Input<String> entrypoint,

  /// Filter expression that determines whether this policy applies. Maximum 4096 UTF-8 bytes.
  required final pulumi.Input<String> filter,

  /// Name of the policy
  required final pulumi.Input<String> name,

  /// Inline Rego source with a package beginning with "policy." Maximum 16384 UTF-8 bytes.
  required final pulumi.Input<String> regoSource,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'entrypoint': entrypoint,
      'filter': filter,
      'name': name,
      'regoSource': regoSource,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      entrypoint: pulumi.decodeInput(map['entrypoint'], pulumi.decodeString),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regoSource: pulumi.decodeInput(map['regoSource'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
