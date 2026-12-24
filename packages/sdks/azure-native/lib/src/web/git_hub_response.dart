// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_registration_response.dart';
import 'login_scopes_response.dart';

/// The configuration settings of the GitHub provider.
class const GitHubResponse({
  /// &lt;code&gt;false&lt;/code&gt; if the GitHub provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the login flow.
  final pulumi.Input<LoginScopesResponse?>? login,

  /// The configuration settings of the app registration for the GitHub provider.
  final pulumi.Input<ClientRegistrationResponse?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            LoginScopesResponse,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            ClientRegistrationResponse,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        LoginScopesResponse.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        ClientRegistrationResponse.fromMap,
      ),
    );
  }
}
