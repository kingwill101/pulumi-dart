// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOfferAccessToken.
class const GetOfferAccessTokenResult({
  /// The access token.
  final String? accessToken,

  /// The disk id.
  final String? diskId,

  /// The access token creation status.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'diskId': ?diskId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptional(
        map['accessToken'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptional(map['diskId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
