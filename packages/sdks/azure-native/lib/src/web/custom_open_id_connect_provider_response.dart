// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_id_connect_login_response.dart';
import 'open_id_connect_registration_response.dart';

/// The configuration settings of the custom Open ID Connect provider.
class const CustomOpenIdConnectProviderResponse({
  /// &lt;code&gt;false&lt;/code&gt; if the custom Open ID provider provider should not be enabled; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the login flow of the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectLoginResponse?>? login,

  /// The configuration settings of the app registration for the custom Open ID Connect provider.
  final pulumi.Input<OpenIdConnectRegistrationResponse?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectLoginResponse,
            Map<String, dynamic>
          >(login, (value) => value.toMap()),
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIdConnectRegistrationResponse,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      login: pulumi.decodeOptionalObjectInput(
        map['login'],
        OpenIdConnectLoginResponse.fromMap,
      ),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        OpenIdConnectRegistrationResponse.fromMap,
      ),
    );
  }
}
