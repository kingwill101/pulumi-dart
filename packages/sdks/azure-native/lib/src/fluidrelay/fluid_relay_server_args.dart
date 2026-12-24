// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties.dart';
import 'identity.dart';

/// {@template pulumi_fluidrelay_fluid_relay_server_args_doc}
/// The set of arguments for FluidRelayServer.
/// {@endtemplate}
/// {@macro pulumi_fluidrelay_fluid_relay_server_args_doc}
class const FluidRelayServerArgs({
  /// All encryption configuration for a resource.
  final pulumi.Input<EncryptionProperties?>? encryption,

  /// The Fluid Relay server resource name.
  final pulumi.Input<String?>? fluidRelayServerName,

  /// The type of identity used for the resource.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Provision states for FluidRelay RP
  final pulumi.Input<dynamic>? provisioningState,

  /// The resource group containing the resource.
  required final pulumi.Input<String> resourceGroup,

  /// Sku of the storage associated with the resource
  final pulumi.Input<dynamic>? storagesku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionProperties,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'fluidRelayServerName': ?fluidRelayServerName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'provisioningState': ?provisioningState,
      'resourceGroup': resourceGroup,
      'storagesku': ?storagesku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionProperties.fromMap,
      ),
      fluidRelayServerName: pulumi.decodeOptionalInput(
        map['fluidRelayServerName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      storagesku: pulumi.decodeOptionalInput(
        map['storagesku'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
