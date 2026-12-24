// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'adapter_property_overrides.dart';
import 'qos_policy_overrides.dart';
import 'virtual_switch_configuration_overrides.dart';

/// The Intents of a cluster.
class Intents {
  /// Array of network interfaces used for the network intent.
  final pulumi.Input<List<String>?>? adapter;

  /// Set Adapter PropertyOverrides for cluster.
  final pulumi.Input<AdapterPropertyOverrides?>? adapterPropertyOverrides;

  /// Name of the network intent you wish to create.
  final pulumi.Input<String?>? name;

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<bool?>? overrideAdapterProperty;

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<bool?>? overrideQosPolicy;

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<bool?>? overrideVirtualSwitchConfiguration;

  /// Set QoS PolicyOverrides for cluster.
  final pulumi.Input<QosPolicyOverrides?>? qosPolicyOverrides;

  /// List of network traffic types. Only allowed values are 'Compute', 'Storage', 'Management'.
  final pulumi.Input<List<String>?>? trafficType;

  /// Set virtualSwitch ConfigurationOverrides for cluster.
  final pulumi.Input<VirtualSwitchConfigurationOverrides?>?
  virtualSwitchConfigurationOverrides;

  /// Creates a new [Intents].
  /// [adapter] Array of network interfaces used for the network intent.
  /// [adapterPropertyOverrides] Set Adapter PropertyOverrides for cluster.
  /// [name] Name of the network intent you wish to create.
  /// [overrideAdapterProperty] This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  /// [overrideQosPolicy] This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  /// [overrideVirtualSwitchConfiguration] This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  /// [qosPolicyOverrides] Set QoS PolicyOverrides for cluster.
  /// [trafficType] List of network traffic types. Only allowed values are 'Compute', 'Storage', 'Management'.
  /// [virtualSwitchConfigurationOverrides] Set virtualSwitch ConfigurationOverrides for cluster.
  new({
    this.adapter,
    this.adapterPropertyOverrides,
    this.name,
    pulumi.Input<bool?>? overrideAdapterProperty,
    pulumi.Input<bool?>? overrideQosPolicy,
    pulumi.Input<bool?>? overrideVirtualSwitchConfiguration,
    this.qosPolicyOverrides,
    this.trafficType,
    this.virtualSwitchConfigurationOverrides,
  }) : overrideAdapterProperty =
           overrideAdapterProperty ?? pulumi.Input.fromValue(false),
       overrideQosPolicy = overrideQosPolicy ?? pulumi.Input.fromValue(false),
       overrideVirtualSwitchConfiguration =
           overrideVirtualSwitchConfiguration ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapter': ?adapter,
      'adapterPropertyOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            AdapterPropertyOverrides,
            Map<String, dynamic>
          >(adapterPropertyOverrides, (value) => value.toMap()),
      'name': ?name,
      'overrideAdapterProperty': ?overrideAdapterProperty,
      'overrideQosPolicy': ?overrideQosPolicy,
      'overrideVirtualSwitchConfiguration': ?overrideVirtualSwitchConfiguration,
      'qosPolicyOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            QosPolicyOverrides,
            Map<String, dynamic>
          >(qosPolicyOverrides, (value) => value.toMap()),
      'trafficType': ?trafficType,
      'virtualSwitchConfigurationOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualSwitchConfigurationOverrides,
            Map<String, dynamic>
          >(virtualSwitchConfigurationOverrides, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapter: pulumi.decodeOptionalInput(
        map['adapter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      adapterPropertyOverrides: pulumi.decodeOptionalObjectInput(
        map['adapterPropertyOverrides'],
        AdapterPropertyOverrides.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideAdapterProperty: pulumi.decodeOptionalInput(
        map['overrideAdapterProperty'],
        pulumi.decodeBool,
      ),
      overrideQosPolicy: pulumi.decodeOptionalInput(
        map['overrideQosPolicy'],
        pulumi.decodeBool,
      ),
      overrideVirtualSwitchConfiguration: pulumi.decodeOptionalInput(
        map['overrideVirtualSwitchConfiguration'],
        pulumi.decodeBool,
      ),
      qosPolicyOverrides: pulumi.decodeOptionalObjectInput(
        map['qosPolicyOverrides'],
        QosPolicyOverrides.fromMap,
      ),
      trafficType: pulumi.decodeOptionalInput(
        map['trafficType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualSwitchConfigurationOverrides: pulumi.decodeOptionalObjectInput(
        map['virtualSwitchConfigurationOverrides'],
        VirtualSwitchConfigurationOverrides.fromMap,
      ),
    );
  }
}
