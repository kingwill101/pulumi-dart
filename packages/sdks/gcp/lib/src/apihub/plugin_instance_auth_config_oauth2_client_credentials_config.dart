// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_auth_config_oauth2_client_credentials_config_client_secret.dart';

class const PluginInstanceAuthConfigOauth2ClientCredentialsConfig({
  /// The client identifier.
  required final pulumi.Input<String> clientId,

  /// Secret provides a reference to entries in Secret Manager.
  required final pulumi.Input<
    PluginInstanceAuthConfigOauth2ClientCredentialsConfigClientSecret
  >
  clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret':
          pulumi.Input.mapInputValue<
            PluginInstanceAuthConfigOauth2ClientCredentialsConfigClientSecret,
            Map<String, dynamic>
          >(clientSecret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeObjectInput(
        map['clientSecret'],
        PluginInstanceAuthConfigOauth2ClientCredentialsConfigClientSecret
            .fromMap,
      ),
    );
  }
}
