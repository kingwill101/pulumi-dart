// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedInstanceAzureActiveDirectoryAdministrator({
  /// Specifies whether only Azure AD authentication can be used to log in to this SQL Managed Instance. When `true`, the `administratorLogin` and `administratorLoginPassword` properties can be omitted. Defaults to `false`.
  final pulumi.Input<bool?>? azureadAuthenticationOnlyEnabled,

  /// The login username of the Azure AD Administrator of this SQL Managed Instance.
  required final pulumi.Input<String> loginUsername,

  /// The object id of the Azure AD Administrator of this SQL Managed Instance.
  required final pulumi.Input<String> objectId,

  /// The principal type of the Azure AD Administrator of this SQL Managed Instance. Possible values are `Application`, `Group`, `User`.
  required final pulumi.Input<String> principalType,

  /// The tenant id of the Azure AD Administrator of this SQL Managed Instance. Should be specified if the Azure AD Administrator is homed in a different tenant to the SQL Managed Instance.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadAuthenticationOnlyEnabled': ?azureadAuthenticationOnlyEnabled,
      'loginUsername': loginUsername,
      'objectId': objectId,
      'principalType': principalType,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadAuthenticationOnlyEnabled: pulumi.decodeOptionalInput(
        map['azureadAuthenticationOnlyEnabled'],
        pulumi.decodeBool,
      ),
      loginUsername: pulumi.decodeInput(
        map['loginUsername'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
