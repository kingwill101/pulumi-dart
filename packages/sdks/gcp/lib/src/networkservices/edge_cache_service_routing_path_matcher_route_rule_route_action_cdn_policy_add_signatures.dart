// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCdnPolicyAddSignatures({
  /// The actions to take to add signatures to responses.
  /// Each value may be one of: `GENERATE_COOKIE`, `GENERATE_TOKEN_HLS_COOKIELESS`, `PROPAGATE_TOKEN_HLS_COOKIELESS`.
  required final pulumi.Input<String> actions,

  /// The parameters to copy from the verified token to the generated token.
  /// Only the following parameters may be copied:
  /// * `PathGlobs`
  final pulumi.Input<List<String>?>? copiedParameters,

  /// The keyset to use for signature generation.
  /// The following are both valid paths to an EdgeCacheKeyset resource:
  /// * `projects/project/locations/global/edgeCacheKeysets/yourKeyset`
  /// * `yourKeyset`
  /// This must be specified when the GENERATE_COOKIE or GENERATE_TOKEN_HLS_COOKIELESS actions are specified.  This field may not be specified otherwise.
  final pulumi.Input<String?>? keyset,

  /// The query parameter in which to put the generated token.
  /// If not specified, defaults to `edge-cache-token`.
  /// If specified, the name must be 1-64 characters long and match the regular expression `a-zA-Z*` which means the first character must be a letter, and all following characters must be a dash, underscore, letter or digit.
  /// This field may only be set when the GENERATE_TOKEN_HLS_COOKIELESS or PROPAGATE_TOKEN_HLS_COOKIELESS actions are specified.
  final pulumi.Input<String?>? tokenQueryParameter,

  /// The duration the token is valid starting from the moment the token is first generated.
  /// Defaults to `86400s` (1 day).
  /// The TTL must be &gt;= 0 and &lt;= 604,800 seconds (1 week).
  /// This field may only be specified when the GENERATE_COOKIE or GENERATE_TOKEN_HLS_COOKIELESS actions are specified.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  final pulumi.Input<String?>? tokenTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'copiedParameters': ?copiedParameters,
      'keyset': ?keyset,
      'tokenQueryParameter': ?tokenQueryParameter,
      'tokenTtl': ?tokenTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(map['actions'], pulumi.decodeString),
      copiedParameters: pulumi.decodeOptionalInput(
        map['copiedParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyset: pulumi.decodeOptionalInput(map['keyset'], pulumi.decodeString),
      tokenQueryParameter: pulumi.decodeOptionalInput(
        map['tokenQueryParameter'],
        pulumi.decodeString,
      ),
      tokenTtl: pulumi.decodeOptionalInput(
        map['tokenTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
