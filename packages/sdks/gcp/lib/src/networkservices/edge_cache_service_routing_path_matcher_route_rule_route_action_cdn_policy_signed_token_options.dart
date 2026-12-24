// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleRouteActionCdnPolicySignedTokenOptions({
  /// The allowed signature algorithms to use.
  /// Defaults to using only ED25519.
  /// You may specify up to 3 signature algorithms to use.
  /// Each value may be one of: `ED25519`, `HMAC_SHA_256`, `HMAC_SHA1`.
  final pulumi.Input<List<String>?>? allowedSignatureAlgorithms,

  /// The query parameter in which to find the token.
  /// The name must be 1-64 characters long and match the regular expression `a-zA-Z*` which means the first character must be a letter, and all following characters must be a dash, underscore, letter or digit.
  /// Defaults to `edge-cache-token`.
  final pulumi.Input<String?>? tokenQueryParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedSignatureAlgorithms': ?allowedSignatureAlgorithms,
      'tokenQueryParameter': ?tokenQueryParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSignatureAlgorithms: pulumi.decodeOptionalInput(
        map['allowedSignatureAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenQueryParameter: pulumi.decodeOptionalInput(
        map['tokenQueryParameter'],
        pulumi.decodeString,
      ),
    );
  }
}
