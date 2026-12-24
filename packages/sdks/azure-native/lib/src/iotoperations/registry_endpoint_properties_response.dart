// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_trusted_settings_response.dart';

/// RegistryEndpoint properties
class const RegistryEndpointPropertiesResponse({
  /// The authentication settings for the Azure Container Registry.
  required final pulumi.Input<dynamic> authentication,

  /// The Container Registry endpoint hostname.
  required final pulumi.Input<String> host,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Trust settings for the registry endpoint
  final pulumi.Input<RegistryEndpointTrustedSettingsResponse?>? trustSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'host': host,
      'provisioningState': provisioningState,
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEndpointTrustedSettingsResponse,
            Map<String, dynamic>
          >(trustSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeInput(
        map['authentication'],
        (value) => value,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        RegistryEndpointTrustedSettingsResponse.fromMap,
      ),
    );
  }
}
