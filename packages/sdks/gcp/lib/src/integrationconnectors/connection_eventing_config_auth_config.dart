// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_config_auth_config_additional_variable.dart';
import 'connection_eventing_config_auth_config_user_password.dart';

class const ConnectionEventingConfigAuthConfig({
  /// List containing additional auth configs.
  /// Structure is documented below.
  final pulumi.Input<
    List<ConnectionEventingConfigAuthConfigAdditionalVariable>?
  >?
  additionalVariables,

  /// The type of authentication configured.
  final pulumi.Input<String?>? authKey,

  /// authType of the Connection
  /// Possible values are: `USER_PASSWORD`.
  required final pulumi.Input<String> authType,

  /// User password for Authentication.
  /// Structure is documented below.
  required final pulumi.Input<ConnectionEventingConfigAuthConfigUserPassword>
  userPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionEventingConfigAuthConfigAdditionalVariable>,
            List<Map<String, dynamic>>
          >(
            additionalVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionEventingConfigAuthConfigAdditionalVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authKey': ?authKey,
      'authType': authType,
      'userPassword':
          pulumi.Input.mapInputValue<
            ConnectionEventingConfigAuthConfigUserPassword,
            Map<String, dynamic>
          >(userPassword, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVariables: pulumi.decodeOptionalInput(
        map['additionalVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionEventingConfigAuthConfigAdditionalVariable.fromMap,
        ),
      ),
      authKey: pulumi.decodeOptionalInput(map['authKey'], pulumi.decodeString),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      userPassword: pulumi.decodeObjectInput(
        map['userPassword'],
        ConnectionEventingConfigAuthConfigUserPassword.fromMap,
      ),
    );
  }
}
