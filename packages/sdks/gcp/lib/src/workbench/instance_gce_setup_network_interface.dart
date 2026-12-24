// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_gce_setup_network_interface_access_config.dart';

class const InstanceGceSetupNetworkInterface({
  /// Optional. An array of configurations for this interface. Currently, only one access
  /// config, ONE_TO_ONE_NAT, is supported. If no accessConfigs specified, the
  /// instance will have an external internet access through an ephemeral
  /// external IP address.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceGceSetupNetworkInterfaceAccessConfig>?>?
  accessConfigs,

  /// Optional. The name of the VPC that this VM instance is in.
  final pulumi.Input<String?>? network,

  /// Optional. The type of vNIC to be used on this interface. This
  /// may be gVNIC or VirtioNet.
  /// Possible values are: `VIRTIO_NET`, `GVNIC`.
  final pulumi.Input<String?>? nicType,

  /// Optional. The name of the subnet that this VM instance is in.
  final pulumi.Input<String?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceGceSetupNetworkInterfaceAccessConfig>,
            List<Map<String, dynamic>>
          >(
            accessConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceGceSetupNetworkInterfaceAccessConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'network': ?network,
      'nicType': ?nicType,
      'subnet': ?subnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfigs: pulumi.decodeOptionalInput(
        map['accessConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceGceSetupNetworkInterfaceAccessConfig.fromMap,
        ),
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      nicType: pulumi.decodeOptionalInput(map['nicType'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalInput(map['subnet'], pulumi.decodeString),
    );
  }
}
