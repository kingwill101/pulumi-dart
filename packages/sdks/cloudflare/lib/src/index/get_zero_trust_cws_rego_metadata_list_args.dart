// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_cws_rego_metadata_list_get_zero_trust_cws_rego_metadata_list_args_doc}
/// Arguments for getZeroTrustCwsRegoMetadataList.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_rego_metadata_list_get_zero_trust_cws_rego_metadata_list_args_doc}
class const GetZeroTrustCwsRegoMetadataListArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter by import path (case-sensitive literal substring match)
  final pulumi.Input<String?>? importPath,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by rego metadata name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final pulumi.Input<String?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'importPath': ?importPath,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      importPath: pulumi.decodeOptionalInput(
        map['importPath'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
    );
  }
}
