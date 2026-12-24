// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_sku_response.dart';
import 'virtual_machine_public_ipaddress_configuration_properties_response.dart';

/// Describes a virtual machines IP Configuration's PublicIPAddress configuration
class const VirtualMachinePublicIPAddressConfigurationResponse({
  /// The publicIP address configuration name.
  required final pulumi.Input<String> name,

  /// Describes a virtual machines IP Configuration's PublicIPAddress configuration
  final pulumi.Input<
    VirtualMachinePublicIPAddressConfigurationPropertiesResponse?
  >?
  properties,

  /// Describes the public IP Sku. It can only be set with OrchestrationMode as Flexible.
  final pulumi.Input<PublicIPAddressSkuResponse?>? sku,

  /// Resource tags applied to the publicIP address created by this PublicIPAddressConfiguration
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePublicIPAddressConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachinePublicIPAddressConfigurationPropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
