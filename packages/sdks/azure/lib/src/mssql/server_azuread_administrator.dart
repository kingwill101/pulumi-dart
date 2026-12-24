// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerAzureadAdministrator({
  /// Specifies whether only AD Users and administrators (e.g. `azuread_administrator[0].login_username`) can be used to login, or also local database users (e.g. `administratorLogin`). When `true`, the `administratorLogin` and `administratorLoginPassword` properties can be omitted.
  final pulumi.Input<bool?>? azureadAuthenticationOnly,

  /// The login username of the Azure AD Administrator of this SQL Server.
  required final pulumi.Input<String> loginUsername,

  /// The object id of the Azure AD Administrator of this SQL Server.
  required final pulumi.Input<String> objectId,

  /// The tenant id of the Azure AD Administrator of this SQL Server.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadAuthenticationOnly': ?azureadAuthenticationOnly,
      'loginUsername': loginUsername,
      'objectId': objectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadAuthenticationOnly: pulumi.decodeOptionalInput(
        map['azureadAuthenticationOnly'],
        pulumi.decodeBool,
      ),
      loginUsername: pulumi.decodeInput(
        map['loginUsername'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
