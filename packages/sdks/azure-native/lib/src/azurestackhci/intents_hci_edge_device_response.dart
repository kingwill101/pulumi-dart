// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adapter_property_overrides_hci_edge_device_response.dart';
import 'qos_policy_overrides_response.dart';
import 'virtual_switch_configuration_overrides_hci_edge_device_response.dart';

/// The Intents of a cluster.
class const IntentsHciEdgeDeviceResponse({
  /// Set Adapter PropertyOverrides for cluster.
  required final pulumi.Input<AdapterPropertyOverridesHciEdgeDeviceResponse>
  adapterPropertyOverrides,

  /// Array of adapters used for the network intent.
  required final pulumi.Input<List<String>> intentAdapters,

  /// Name of the network intent you wish to create.
  required final pulumi.Input<String> intentName,

  /// IntentType for host network intent.
  required final pulumi.Input<double> intentType,

  /// IsComputeIntentSet for host network intent.
  required final pulumi.Input<bool> isComputeIntentSet,

  /// IsManagementIntentSet for host network intent.
  required final pulumi.Input<bool> isManagementIntentSet,

  /// IsNetworkIntentType for host network intent.
  required final pulumi.Input<bool> isNetworkIntentType,

  /// IntentType for host network intent.
  required final pulumi.Input<bool> isOnlyStorage,

  /// IsOnlyStretch for host network intent.
  required final pulumi.Input<bool> isOnlyStretch,

  /// IsStorageIntentSet for host network intent.
  required final pulumi.Input<bool> isStorageIntentSet,

  /// IsStretchIntentSet for host network intent.
  required final pulumi.Input<bool> isStretchIntentSet,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  required final pulumi.Input<bool> overrideAdapterProperty,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  required final pulumi.Input<bool> overrideQosPolicy,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  required final pulumi.Input<bool> overrideVirtualSwitchConfiguration,

  /// Set QoS PolicyOverrides for cluster.
  required final pulumi.Input<QosPolicyOverridesResponse> qosPolicyOverrides,

  /// Scope for host network intent.
  required final pulumi.Input<double> scope,

  /// Set virtualSwitch ConfigurationOverrides for cluster.
  required final pulumi.Input<
    VirtualSwitchConfigurationOverridesHciEdgeDeviceResponse
  >
  virtualSwitchConfigurationOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapterPropertyOverrides':
          pulumi.Input.mapInputValue<
            AdapterPropertyOverridesHciEdgeDeviceResponse,
            Map<String, dynamic>
          >(adapterPropertyOverrides, (value) => value.toMap()),
      'intentAdapters': intentAdapters,
      'intentName': intentName,
      'intentType': intentType,
      'isComputeIntentSet': isComputeIntentSet,
      'isManagementIntentSet': isManagementIntentSet,
      'isNetworkIntentType': isNetworkIntentType,
      'isOnlyStorage': isOnlyStorage,
      'isOnlyStretch': isOnlyStretch,
      'isStorageIntentSet': isStorageIntentSet,
      'isStretchIntentSet': isStretchIntentSet,
      'overrideAdapterProperty': overrideAdapterProperty,
      'overrideQosPolicy': overrideQosPolicy,
      'overrideVirtualSwitchConfiguration': overrideVirtualSwitchConfiguration,
      'qosPolicyOverrides':
          pulumi.Input.mapInputValue<
            QosPolicyOverridesResponse,
            Map<String, dynamic>
          >(qosPolicyOverrides, (value) => value.toMap()),
      'scope': scope,
      'virtualSwitchConfigurationOverrides':
          pulumi.Input.mapInputValue<
            VirtualSwitchConfigurationOverridesHciEdgeDeviceResponse,
            Map<String, dynamic>
          >(virtualSwitchConfigurationOverrides, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapterPropertyOverrides: pulumi.decodeObjectInput(
        map['adapterPropertyOverrides'],
        AdapterPropertyOverridesHciEdgeDeviceResponse.fromMap,
      ),
      intentAdapters: pulumi.decodeInput(
        map['intentAdapters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      intentName: pulumi.decodeInput(map['intentName'], pulumi.decodeString),
      intentType: pulumi.decodeInput(map['intentType'], pulumi.decodeNumber),
      isComputeIntentSet: pulumi.decodeInput(
        map['isComputeIntentSet'],
        pulumi.decodeBool,
      ),
      isManagementIntentSet: pulumi.decodeInput(
        map['isManagementIntentSet'],
        pulumi.decodeBool,
      ),
      isNetworkIntentType: pulumi.decodeInput(
        map['isNetworkIntentType'],
        pulumi.decodeBool,
      ),
      isOnlyStorage: pulumi.decodeInput(
        map['isOnlyStorage'],
        pulumi.decodeBool,
      ),
      isOnlyStretch: pulumi.decodeInput(
        map['isOnlyStretch'],
        pulumi.decodeBool,
      ),
      isStorageIntentSet: pulumi.decodeInput(
        map['isStorageIntentSet'],
        pulumi.decodeBool,
      ),
      isStretchIntentSet: pulumi.decodeInput(
        map['isStretchIntentSet'],
        pulumi.decodeBool,
      ),
      overrideAdapterProperty: pulumi.decodeInput(
        map['overrideAdapterProperty'],
        pulumi.decodeBool,
      ),
      overrideQosPolicy: pulumi.decodeInput(
        map['overrideQosPolicy'],
        pulumi.decodeBool,
      ),
      overrideVirtualSwitchConfiguration: pulumi.decodeInput(
        map['overrideVirtualSwitchConfiguration'],
        pulumi.decodeBool,
      ),
      qosPolicyOverrides: pulumi.decodeObjectInput(
        map['qosPolicyOverrides'],
        QosPolicyOverridesResponse.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeNumber),
      virtualSwitchConfigurationOverrides: pulumi.decodeObjectInput(
        map['virtualSwitchConfigurationOverrides'],
        VirtualSwitchConfigurationOverridesHciEdgeDeviceResponse.fromMap,
      ),
    );
  }
}
