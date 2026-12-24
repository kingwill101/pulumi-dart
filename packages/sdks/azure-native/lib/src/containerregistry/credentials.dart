// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_registry_credentials.dart';
import 'source_registry_credentials.dart';

/// The parameters that describes a set of credentials that will be used when a run is invoked.
class const Credentials({
  /// Describes the credential parameters for accessing other custom registries. The key
  /// for the dictionary item will be the registry login server (myregistry.azurecr.io) and
  /// the value of the item will be the registry credentials for accessing the registry.
  final pulumi.Input<Map<String, CustomRegistryCredentials>?>? customRegistries,

  /// Describes the credential parameters for accessing the source registry.
  final pulumi.Input<SourceRegistryCredentials?>? sourceRegistry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRegistries':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, CustomRegistryCredentials>,
            Map<String, Map<String, dynamic>>
          >(
            customRegistries,
            (value) =>
                pulumi.Input.encodeMapValues<
                  CustomRegistryCredentials,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceRegistry':
          ?pulumi.Input.mapOptionalInputValue<
            SourceRegistryCredentials,
            Map<String, dynamic>
          >(sourceRegistry, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRegistries: pulumi.decodeOptionalInput(
        map['customRegistries'],
        (value) =>
            pulumi.decodeObjectMap(value, CustomRegistryCredentials.fromMap),
      ),
      sourceRegistry: pulumi.decodeOptionalObjectInput(
        map['sourceRegistry'],
        SourceRegistryCredentials.fromMap,
      ),
    );
  }
}
