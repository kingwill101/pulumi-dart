// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOnlineEndpointToken.
class GetOnlineEndpointTokenResult {
  /// Access token for endpoint authentication.
  final String? accessToken;

  /// Access token expiry time (UTC).
  final double? expiryTimeUtc;

  /// Refresh access token after time (UTC).
  final double? refreshAfterTimeUtc;

  /// Access token type.
  final String? tokenType;

  /// Creates a new [GetOnlineEndpointTokenResult].
  /// [accessToken] Access token for endpoint authentication.
  /// [expiryTimeUtc] Access token expiry time (UTC).
  /// [refreshAfterTimeUtc] Refresh access token after time (UTC).
  /// [tokenType] Access token type.
  new({
    this.accessToken,
    double? expiryTimeUtc,
    double? refreshAfterTimeUtc,
    this.tokenType,
  }) : expiryTimeUtc = expiryTimeUtc ?? 0,
       refreshAfterTimeUtc = refreshAfterTimeUtc ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'expiryTimeUtc': ?expiryTimeUtc,
      'refreshAfterTimeUtc': ?refreshAfterTimeUtc,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      expiryTimeUtc: pulumi.decodeOptional(
        map['expiryTimeUtc'],
        pulumi.decodeNumber,
      ),
      refreshAfterTimeUtc: pulumi.decodeOptional(
        map['refreshAfterTimeUtc'],
        pulumi.decodeNumber,
      ),
      tokenType: pulumi.decodeOptional(map['tokenType'], pulumi.decodeString),
    );
  }
}
