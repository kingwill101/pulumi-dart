// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_public_ips_get_public_ips_args_doc}
/// Arguments for getPublicIPs.
/// {@endtemplate}
/// {@macro pulumi_network_get_public_ips_get_public_ips_args_doc}
class const GetPublicIPsArgs({
  /// The Allocation Type for the Public IP Address. Possible values include `Static` or `Dynamic`.
  final pulumi.Input<String?>? allocationType,

  /// Filter to include IP Addresses which are attached to a device, such as a VM/LB (`Attached`) or unattached (`Unattached`).
  final pulumi.Input<String?>? attachmentStatus,

  /// A prefix match used for the IP Addresses `name` field, case sensitive.
  final pulumi.Input<String?>? namePrefix,

  /// Specifies the name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationType': ?allocationType,
      'attachmentStatus': ?attachmentStatus,
      'namePrefix': ?namePrefix,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationType: pulumi.decodeOptionalInput(
        map['allocationType'],
        pulumi.decodeString,
      ),
      attachmentStatus: pulumi.decodeOptionalInput(
        map['attachmentStatus'],
        pulumi.decodeString,
      ),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
