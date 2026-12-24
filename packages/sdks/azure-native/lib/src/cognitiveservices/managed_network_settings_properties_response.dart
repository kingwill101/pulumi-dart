// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_network_settings_ex_response.dart';

/// The properties of the managed network settings of a cognitive services account.
class const ManagedNetworkSettingsPropertiesResponse({
  /// Managed Network settings for a cognitive services account.
  final pulumi.Input<ManagedNetworkSettingsExResponse?>? managedNetwork,

  /// The current deployment state of the managed network resource. The provisioningState is to indicate states for resource provisioning.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedNetworkSettingsExResponse,
            Map<String, dynamic>
          >(managedNetwork, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedNetwork: pulumi.decodeOptionalObjectInput(
        map['managedNetwork'],
        ManagedNetworkSettingsExResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
