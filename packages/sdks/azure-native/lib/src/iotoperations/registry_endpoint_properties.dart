// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_endpoint_trusted_settings.dart';

/// RegistryEndpoint properties
class const RegistryEndpointProperties({
  /// The authentication settings for the Azure Container Registry.
  required final pulumi.Input<dynamic> authentication,

  /// The Container Registry endpoint hostname.
  required final pulumi.Input<String> host,

  /// Trust settings for the registry endpoint
  final pulumi.Input<RegistryEndpointTrustedSettings?>? trustSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': authentication,
      'host': host,
      'trustSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEndpointTrustedSettings,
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
      trustSettings: pulumi.decodeOptionalObjectInput(
        map['trustSettings'],
        RegistryEndpointTrustedSettings.fromMap,
      ),
    );
  }
}
