// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a active directory administrator.
class const ManagedInstanceExternalAdministratorResponse({
  /// Type of the sever administrator.
  final pulumi.Input<String?>? administratorType,

  /// Azure Active Directory only Authentication enabled.
  final pulumi.Input<bool?>? azureADOnlyAuthentication,

  /// Login name of the server administrator.
  final pulumi.Input<String?>? login,

  /// Principal Type of the sever administrator.
  final pulumi.Input<String?>? principalType,

  /// SID (object ID) of the server administrator.
  final pulumi.Input<String?>? sid,

  /// Tenant ID of the administrator.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorType': ?administratorType,
      'azureADOnlyAuthentication': ?azureADOnlyAuthentication,
      'login': ?login,
      'principalType': ?principalType,
      'sid': ?sid,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorType: pulumi.decodeOptionalInput(
        map['administratorType'],
        pulumi.decodeString,
      ),
      azureADOnlyAuthentication: pulumi.decodeOptionalInput(
        map['azureADOnlyAuthentication'],
        pulumi.decodeBool,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
