// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smart_identity_provider_configuration_response.dart';

/// Authentication configuration information
class const FhirServiceAuthenticationConfigurationResponse({
  /// The audience url for the service
  final pulumi.Input<String?>? audience,

  /// The authority url for the service
  final pulumi.Input<String?>? authority,

  /// The array of identity provider configurations for SMART on FHIR authentication.
  final pulumi.Input<List<SmartIdentityProviderConfigurationResponse>?>?
  smartIdentityProviders,

  /// If the SMART on FHIR proxy is enabled
  final pulumi.Input<bool?>? smartProxyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'authority': ?authority,
      'smartIdentityProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<SmartIdentityProviderConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            smartIdentityProviders,
            (value) =>
                pulumi.Input.encodeList<
                  SmartIdentityProviderConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'smartProxyEnabled': ?smartProxyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      smartIdentityProviders: pulumi.decodeOptionalInput(
        map['smartIdentityProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          SmartIdentityProviderConfigurationResponse.fromMap,
        ),
      ),
      smartProxyEnabled: pulumi.decodeOptionalInput(
        map['smartProxyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
