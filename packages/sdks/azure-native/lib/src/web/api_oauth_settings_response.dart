// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_oauth_settings_parameter_response.dart';

/// OAuth settings for the connection provider
class const ApiOAuthSettingsResponse({
  /// Resource provider client id
  final pulumi.Input<String?>? clientId,

  /// Client Secret needed for OAuth
  final pulumi.Input<String?>? clientSecret,

  /// OAuth parameters key is the name of parameter
  final pulumi.Input<Map<String, ApiOAuthSettingsParameterResponse>?>?
  customParameters,

  /// Identity provider
  final pulumi.Input<String?>? identityProvider,

  /// Read only properties for this oauth setting.
  final pulumi.Input<dynamic>? properties,

  /// Url
  final pulumi.Input<String?>? redirectUrl,

  /// OAuth scopes
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'customParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ApiOAuthSettingsParameterResponse>,
            Map<String, Map<String, dynamic>>
          >(
            customParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ApiOAuthSettingsParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identityProvider': ?identityProvider,
      'properties': ?properties,
      'redirectUrl': ?redirectUrl,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      customParameters: pulumi.decodeOptionalInput(
        map['customParameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ApiOAuthSettingsParameterResponse.fromMap,
        ),
      ),
      identityProvider: pulumi.decodeOptionalInput(
        map['identityProvider'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
