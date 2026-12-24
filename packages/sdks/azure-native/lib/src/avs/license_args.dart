// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_firewall_license_properties.dart';

/// {@template pulumi_avs_license_args_doc}
/// The set of arguments for License.
/// {@endtemplate}
/// {@macro pulumi_avs_license_args_doc}
class const LicenseArgs({
  /// Name of the license.
  final pulumi.Input<String?>? licenseName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<VmwareFirewallLicenseProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseName': ?licenseName,
      'privateCloudName': privateCloudName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareFirewallLicenseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseName: pulumi.decodeOptionalInput(
        map['licenseName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VmwareFirewallLicenseProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
