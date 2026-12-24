// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentityPoolCognitoIdentityProvider({
  /// The client ID for the Amazon Cognito Identity User Pool.
  final pulumi.Input<String?>? clientId,

  /// The provider name for an Amazon Cognito Identity User Pool.
  final pulumi.Input<String?>? providerName,

  /// Whether server-side token validation is enabled for the identity provider’s token or not.
  final pulumi.Input<bool?>? serverSideTokenCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'providerName': ?providerName,
      'serverSideTokenCheck': ?serverSideTokenCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      serverSideTokenCheck: pulumi.decodeOptionalInput(
        map['serverSideTokenCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
