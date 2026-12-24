// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_workload_zero_trust_cws_workload_args_doc}
/// The set of arguments for ZeroTrustCwsWorkload.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_workload_zero_trust_cws_workload_args_doc}
class const ZeroTrustCwsWorkloadArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Optional free-form description.
  final pulumi.Input<String?>? description,

  /// Filter expression selecting the requests this workload matches. Maximum 4096 UTF-8 bytes.
  required final pulumi.Input<String> filter,

  /// Human-readable handle; unique per account.
  required final pulumi.Input<String> name,

  /// Tags to attach. Keys are limited to 256 UTF-8 bytes and values to 1024 UTF-8 bytes.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'filter': filter,
      'name': name,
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
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
