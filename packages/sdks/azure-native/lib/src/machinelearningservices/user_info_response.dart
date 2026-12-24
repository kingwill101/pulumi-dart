// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User who created.
class const UserInfoResponse({
  /// A user alternate sec id. This represents the user in a different identity provider system Eg.1:live.com:puid
  final pulumi.Input<String?>? userAltSecId,

  /// A user identity provider. Eg live.com
  final pulumi.Input<String?>? userIdp,

  /// The issuer which issued the token for this user.
  final pulumi.Input<String?>? userIss,

  /// A user's full name or a service principal's app ID.
  final pulumi.Input<String?>? userName,

  /// A user or service principal's object ID..
  final pulumi.Input<String?>? userObjectId,

  /// A user or service principal's PuID.
  final pulumi.Input<String?>? userPuId,

  /// A user or service principal's tenant ID.
  final pulumi.Input<String?>? userTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userAltSecId': ?userAltSecId,
      'userIdp': ?userIdp,
      'userIss': ?userIss,
      'userName': ?userName,
      'userObjectId': ?userObjectId,
      'userPuId': ?userPuId,
      'userTenantId': ?userTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userAltSecId: pulumi.decodeOptionalInput(
        map['userAltSecId'],
        pulumi.decodeString,
      ),
      userIdp: pulumi.decodeOptionalInput(map['userIdp'], pulumi.decodeString),
      userIss: pulumi.decodeOptionalInput(map['userIss'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      userObjectId: pulumi.decodeOptionalInput(
        map['userObjectId'],
        pulumi.decodeString,
      ),
      userPuId: pulumi.decodeOptionalInput(
        map['userPuId'],
        pulumi.decodeString,
      ),
      userTenantId: pulumi.decodeOptionalInput(
        map['userTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
