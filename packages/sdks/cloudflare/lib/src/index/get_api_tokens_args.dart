// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_api_tokens_get_api_tokens_args_doc}
/// Arguments for getApiTokens.
/// {@endtemplate}
/// {@macro pulumi_index_get_api_tokens_get_api_tokens_args_doc}
class const GetApiTokensArgs({
  /// Direction to order results.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// When true, includes recently-expired tokens in the response.
  final pulumi.Input<bool?>? includeExpired,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'includeExpired': ?includeExpired,
      'maxItems': ?maxItems,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      includeExpired: pulumi.decodeOptionalInput(
        map['includeExpired'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
