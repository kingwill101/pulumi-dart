// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_orchestrated_virtual_machine_scale_set_network_interface_ip_configuration_public_ip_address_ip_tag.dart';

class const GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddress({
  /// The domain name label for the DNS settings.
  required final pulumi.Input<String> domainNameLabel,

  /// The idle timeout in minutes.
  required final pulumi.Input<int> idleTimeoutInMinutes,

  /// A list of `ipTag` blocks as defined below.
  required final pulumi.Input<
    List<
      GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
    >
  >
  ipTags,

  /// The name of this Orchestrated Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The ID of the public IP prefix.
  required final pulumi.Input<String> publicIpPrefixId,

  /// The Internet Protocol Version of the public IP address.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': domainNameLabel,
      'idleTimeoutInMinutes': idleTimeoutInMinutes,
      'ipTags':
          pulumi.Input.mapInputValue<
            List<
              GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
            >,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'publicIpPrefixId': publicIpPrefixId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      idleTimeoutInMinutes: pulumi.decodeInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipTags: pulumi.decodeInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfigurationPublicIpAddressIpTag
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicIpPrefixId: pulumi.decodeInput(
        map['publicIpPrefixId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
