// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_registration_response.dart';
import 'login_scopes_response.dart';

/// The configuration settings of the Facebook provider.
class const FacebookResponse({
  /// &lt;code&gt;false&lt;/code&gt; if the Facebook provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The version of the Facebook api to be used while logging in.
  final pulumi.Input<String?>? graphApiVersion,

  /// The configuration settings of the login flow.
  final pulumi.Input<LoginScopesResponse?>? login,

  /// The configuration settings of the app registration for the Facebook provider.
  final pulumi.Input<AppRegistrationResponse?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'graphApiVersion': ?graphApiVersion,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            LoginScopesResponse,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            AppRegistrationResponse,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      graphApiVersion: pulumi.decodeOptionalInput(
        map['graphApiVersion'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        LoginScopesResponse.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        AppRegistrationResponse.fromMap,
      ),
    );
  }
}
