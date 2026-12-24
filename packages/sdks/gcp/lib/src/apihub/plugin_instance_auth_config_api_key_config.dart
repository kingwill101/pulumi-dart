// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_instance_auth_config_api_key_config_api_key.dart';

class const PluginInstanceAuthConfigApiKeyConfig({
  /// Secret provides a reference to entries in Secret Manager.
  /// Structure is documented below.
  required final pulumi.Input<PluginInstanceAuthConfigApiKeyConfigApiKey>
  apiKey,

  /// The location of the API key.
  /// The default value is QUERY.
  /// Possible values:
  /// HTTP_ELEMENT_LOCATION_UNSPECIFIED
  /// QUERY
  /// HEADER
  /// PATH
  /// BODY
  /// COOKIE
  required final pulumi.Input<String> httpElementLocation,

  /// The parameter name of the API key.
  /// E.g. If the API request is "https://example.com/act?api_key=",
  /// "apiKey" would be the parameter name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          pulumi.Input.mapInputValue<
            PluginInstanceAuthConfigApiKeyConfigApiKey,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'httpElementLocation': httpElementLocation,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeObjectInput(
        map['apiKey'],
        PluginInstanceAuthConfigApiKeyConfigApiKey.fromMap,
      ),
      httpElementLocation: pulumi.decodeInput(
        map['httpElementLocation'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
