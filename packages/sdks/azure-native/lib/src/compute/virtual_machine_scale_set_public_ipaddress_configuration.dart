// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_sku.dart';
import 'sub_resource.dart';
import 'virtual_machine_scale_set_ip_tag.dart';
import 'virtual_machine_scale_set_public_ipaddress_configuration_dns_settings.dart';

/// Describes a virtual machines scale set IP Configuration's PublicIPAddress configuration
class const VirtualMachineScaleSetPublicIPAddressConfiguration({
  /// Specify what happens to the public IP when the VM is deleted
  final pulumi.Input<dynamic>? deleteOption,

  /// The dns settings to be applied on the publicIP addresses .
  final pulumi.Input<
    VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettings?
  >?
  dnsSettings,

  /// The idle timeout of the public IP address.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The list of IP tags associated with the public IP address.
  final pulumi.Input<List<VirtualMachineScaleSetIpTag>?>? ipTags,

  /// The publicIP address configuration name.
  required final pulumi.Input<String> name,

  /// Available from Api-Version 2019-07-01 onwards, it represents whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4. Possible values are: 'IPv4' and 'IPv6'.
  final pulumi.Input<dynamic>? publicIPAddressVersion,

  /// The PublicIPPrefix from which to allocate publicIP addresses.
  final pulumi.Input<SubResource?>? publicIPPrefix,

  /// Describes the public IP Sku. It can only be set with OrchestrationMode as Flexible.
  final pulumi.Input<PublicIPAddressSku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOption': ?deleteOption,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetIpTag>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetIpTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettings.fromMap,
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualMachineScaleSetIpTag.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        (value) => value,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResource.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSku.fromMap,
      ),
    );
  }
}
