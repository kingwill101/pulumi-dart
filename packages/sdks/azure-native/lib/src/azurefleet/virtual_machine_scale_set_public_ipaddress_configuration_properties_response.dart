// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'virtual_machine_scale_set_ip_tag_response.dart';
import 'virtual_machine_scale_set_public_ipaddress_configuration_dns_settings_response.dart';

/// Describes a virtual machines scale set IP Configuration's PublicIPAddress
/// configuration
class const VirtualMachineScaleSetPublicIPAddressConfigurationPropertiesResponse({
  /// Specify what happens to the public IP when the VM is deleted
  final pulumi.Input<String?>? deleteOption,

  /// The dns settings to be applied on the publicIP addresses .
  final pulumi.Input<
    VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettingsResponse?
  >?
  dnsSettings,

  /// The idle timeout of the public IP address.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The list of IP tags associated with the public IP address.
  final pulumi.Input<List<VirtualMachineScaleSetIpTagResponse>?>? ipTags,

  /// Available from Api-Version 2019-07-01 onwards, it represents whether the
  /// specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4. Possible
  /// values are: 'IPv4' and 'IPv6'.
  final pulumi.Input<String?>? publicIPAddressVersion,

  /// The PublicIPPrefix from which to allocate publicIP addresses.
  final pulumi.Input<SubResourceResponse?>? publicIPPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOption': ?deleteOption,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettingsResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineScaleSetIpTagResponse>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetIpTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        VirtualMachineScaleSetPublicIPAddressConfigurationDnsSettingsResponse
            .fromMap,
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineScaleSetIpTagResponse.fromMap,
        ),
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
