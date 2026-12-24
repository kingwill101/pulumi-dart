// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed identity token for the managed app resource.
class const ManagedIdentityTokenResponse({
  /// The requested access token.
  final pulumi.Input<String?>? accessToken,

  /// The aud (audience) the access token was request for. This is the same as what was provided in the listTokens request.
  final pulumi.Input<String?>? authorizationAudience,

  /// The number of seconds the access token will be valid.
  final pulumi.Input<String?>? expiresIn,

  /// The timespan when the access token expires. This is represented as the number of seconds from epoch.
  final pulumi.Input<String?>? expiresOn,

  /// The timespan when the access token takes effect. This is represented as the number of seconds from epoch.
  final pulumi.Input<String?>? notBefore,

  /// The Azure resource ID for the issued token. This is either the managed application ID or the user-assigned identity ID.
  final pulumi.Input<String?>? resourceId,

  /// The type of the token.
  final pulumi.Input<String?>? tokenType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'authorizationAudience': ?authorizationAudience,
      'expiresIn': ?expiresIn,
      'expiresOn': ?expiresOn,
      'notBefore': ?notBefore,
      'resourceId': ?resourceId,
      'tokenType': ?tokenType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      authorizationAudience: pulumi.decodeOptionalInput(
        map['authorizationAudience'],
        pulumi.decodeString,
      ),
      expiresIn: pulumi.decodeOptionalInput(
        map['expiresIn'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      tokenType: pulumi.decodeOptionalInput(
        map['tokenType'],
        pulumi.decodeString,
      ),
    );
  }
}
