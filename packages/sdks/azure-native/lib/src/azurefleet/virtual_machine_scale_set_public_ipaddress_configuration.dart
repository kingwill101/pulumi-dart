// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_sku.dart';
import 'virtual_machine_scale_set_public_ipaddress_configuration_properties.dart';

/// Describes a virtual machines scale set IP Configuration's PublicIPAddress
/// configuration
class const VirtualMachineScaleSetPublicIPAddressConfiguration({
  /// The publicIP address configuration name.
  required final pulumi.Input<String> name,

  /// Describes a virtual machines scale set IP Configuration's PublicIPAddress
  /// configuration
  final pulumi.Input<
    VirtualMachineScaleSetPublicIPAddressConfigurationProperties?
  >?
  properties,

  /// Describes the public IP Sku. It can only be set with OrchestrationMode as
  /// Flexible.
  final pulumi.Input<PublicIPAddressSku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetPublicIPAddressConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineScaleSetPublicIPAddressConfigurationProperties.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSku.fromMap,
      ),
    );
  }
}
