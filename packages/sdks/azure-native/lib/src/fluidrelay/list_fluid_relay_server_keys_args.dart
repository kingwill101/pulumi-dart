// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_fluidrelay_list_fluid_relay_server_keys_args_doc}
/// Arguments for listFluidRelayServerKeys.
/// {@endtemplate}
/// {@macro pulumi_fluidrelay_list_fluid_relay_server_keys_args_doc}
class const ListFluidRelayServerKeysArgs({
  /// The Fluid Relay server resource name.
  required final pulumi.Input<String> fluidRelayServerName,

  /// The resource group containing the resource.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fluidRelayServerName': fluidRelayServerName,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fluidRelayServerName: pulumi.decodeInput(
        map['fluidRelayServerName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
