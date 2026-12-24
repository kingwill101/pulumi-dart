// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_deployment_setting_scale_unit_host_network_intent_adapter_property_override.dart';
import 'hci_deployment_setting_scale_unit_host_network_intent_qos_policy_override.dart';
import 'hci_deployment_setting_scale_unit_host_network_intent_virtual_switch_configuration_override.dart';

class const HciDeploymentSettingScaleUnitHostNetworkIntent({
  /// A `adapterPropertyOverride` block as defined above. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<
    HciDeploymentSettingScaleUnitHostNetworkIntentAdapterPropertyOverride?
  >?
  adapterPropertyOverride,

  /// Whether to override adapter properties. Possible values are `true` and `false`. defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? adapterPropertyOverrideEnabled,

  /// Specifies a list of ID of network interfaces used for the network intent. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<String>> adapters,

  /// Specifies the name of the intent. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<String> name,

  /// A `qosPolicyOverride` block as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<
    HciDeploymentSettingScaleUnitHostNetworkIntentQosPolicyOverride?
  >?
  qosPolicyOverride,

  /// Whether to override QoS policy. Possible values are `true` and `false`. defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? qosPolicyOverrideEnabled,

  /// Specifies a list of network traffic types. Possible values are `Compute`, `Storage`, `Management`. Changing this forces a new Stack HCI Deployment Setting to be created.
  required final pulumi.Input<List<String>> trafficTypes,

  /// A `virtualSwitchConfigurationOverride` block as defined below. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<
    HciDeploymentSettingScaleUnitHostNetworkIntentVirtualSwitchConfigurationOverride?
  >?
  virtualSwitchConfigurationOverride,

  /// Whether to override virtual switch configuration. Possible values are `true` and `false`. defaults to `false`. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<bool?>? virtualSwitchConfigurationOverrideEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterPropertyOverride':
          ?pulumi.Input.mapOptionalInputValue<
            HciDeploymentSettingScaleUnitHostNetworkIntentAdapterPropertyOverride,
            Map<String, dynamic>
          >(adapterPropertyOverride, (value) => value.toMap()),
      'adapterPropertyOverrideEnabled': ?adapterPropertyOverrideEnabled,
      'adapters': adapters,
      'name': name,
      'qosPolicyOverride':
          ?pulumi.Input.mapOptionalInputValue<
            HciDeploymentSettingScaleUnitHostNetworkIntentQosPolicyOverride,
            Map<String, dynamic>
          >(qosPolicyOverride, (value) => value.toMap()),
      'qosPolicyOverrideEnabled': ?qosPolicyOverrideEnabled,
      'trafficTypes': trafficTypes,
      'virtualSwitchConfigurationOverride':
          ?pulumi.Input.mapOptionalInputValue<
            HciDeploymentSettingScaleUnitHostNetworkIntentVirtualSwitchConfigurationOverride,
            Map<String, dynamic>
          >(virtualSwitchConfigurationOverride, (value) => value.toMap()),
      'virtualSwitchConfigurationOverrideEnabled':
          ?virtualSwitchConfigurationOverrideEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterPropertyOverride: pulumi.decodeOptionalObjectInput(
        map['adapterPropertyOverride'],
        HciDeploymentSettingScaleUnitHostNetworkIntentAdapterPropertyOverride
            .fromMap,
      ),
      adapterPropertyOverrideEnabled: pulumi.decodeOptionalInput(
        map['adapterPropertyOverrideEnabled'],
        pulumi.decodeBool,
      ),
      adapters: pulumi.decodeInput(
        map['adapters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      qosPolicyOverride: pulumi.decodeOptionalObjectInput(
        map['qosPolicyOverride'],
        HciDeploymentSettingScaleUnitHostNetworkIntentQosPolicyOverride.fromMap,
      ),
      qosPolicyOverrideEnabled: pulumi.decodeOptionalInput(
        map['qosPolicyOverrideEnabled'],
        pulumi.decodeBool,
      ),
      trafficTypes: pulumi.decodeInput(
        map['trafficTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualSwitchConfigurationOverride: pulumi.decodeOptionalObjectInput(
        map['virtualSwitchConfigurationOverride'],
        HciDeploymentSettingScaleUnitHostNetworkIntentVirtualSwitchConfigurationOverride
            .fromMap,
      ),
      virtualSwitchConfigurationOverrideEnabled: pulumi.decodeOptionalInput(
        map['virtualSwitchConfigurationOverrideEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
