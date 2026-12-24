// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit_host_network_intent.dart';
import 'hci_deployment_setting_scale_unit_host_network_storage_network.dart';

class const HciDeploymentSettingScaleUnitHostNetwork({
  /// One or more `intent` blocks as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<
    List<HciDeploymentSettingScaleUnitHostNetworkIntent>
  >
  intents,

  /// Whether allows users to specify IPs and Mask for Storage NICs when Network ATC is not assigning the IPs for storage automatically. Optional parameter required only for [3 nodes switchless deployments](https://learn.microsoft.com/azure-stack/hci/concepts/physical-network-requirements?tabs=overview%2C23H2reqs#using-switchless). Possible values are `true` and `false`. Defaults to `true`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? storageAutoIpEnabled,

  /// Defines how the storage adapters between nodes are connected either switch or switch less. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? storageConnectivitySwitchlessEnabled,

  /// One or more `storageNetwork` blocks as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<
    List<HciDeploymentSettingScaleUnitHostNetworkStorageNetwork>
  >
  storageNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intents':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnitHostNetworkIntent>,
            List<Map<String, dynamic>>
          >(
            intents,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnitHostNetworkIntent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAutoIpEnabled': ?storageAutoIpEnabled,
      'storageConnectivitySwitchlessEnabled':
          ?storageConnectivitySwitchlessEnabled,
      'storageNetworks':
          pulumi.Input.mapInputValue<
            List<HciDeploymentSettingScaleUnitHostNetworkStorageNetwork>,
            List<Map<String, dynamic>>
          >(
            storageNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  HciDeploymentSettingScaleUnitHostNetworkStorageNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intents: pulumi.decodeInput(
        map['intents'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnitHostNetworkIntent.fromMap,
        ),
      ),
      storageAutoIpEnabled: pulumi.decodeOptionalInput(
        map['storageAutoIpEnabled'],
        pulumi.decodeBool,
      ),
      storageConnectivitySwitchlessEnabled: pulumi.decodeOptionalInput(
        map['storageConnectivitySwitchlessEnabled'],
        pulumi.decodeBool,
      ),
      storageNetworks: pulumi.decodeInput(
        map['storageNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          HciDeploymentSettingScaleUnitHostNetworkStorageNetwork.fromMap,
        ),
      ),
    );
  }
}
