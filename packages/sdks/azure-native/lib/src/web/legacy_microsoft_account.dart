// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowed_audiences_validation.dart';
import 'client_registration.dart';
import 'login_scopes.dart';

/// The configuration settings of the legacy Microsoft Account provider.
class const LegacyMicrosoftAccount({
  /// &lt;code&gt;false&lt;/code&gt; if the legacy Microsoft Account provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the login flow.
  final pulumi.Input<LoginScopes?>? login,

  /// The configuration settings of the app registration for the legacy Microsoft Account provider.
  final pulumi.Input<ClientRegistration?>? registration,

  /// The configuration settings of the legacy Microsoft Account provider token validation flow.
  final pulumi.Input<AllowedAudiencesValidation?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            LoginScopes,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            ClientRegistration,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            AllowedAudiencesValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        LoginScopes.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        ClientRegistration.fromMap,
      ),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        AllowedAudiencesValidation.fromMap,
      ),
    );
  }
}
