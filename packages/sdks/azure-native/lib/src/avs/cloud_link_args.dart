// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_cloud_link_args_doc}
/// The set of arguments for CloudLink.
/// {@endtemplate}
/// {@macro pulumi_avs_cloud_link_args_doc}
class const CloudLinkArgs({
  /// Name of the cloud link.
  final pulumi.Input<String?>? cloudLinkName,

  /// Identifier of the other private cloud participating in the link.
  final pulumi.Input<String?>? linkedCloud,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudLinkName': ?cloudLinkName,
      'linkedCloud': ?linkedCloud,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudLinkName: pulumi.decodeOptionalInput(
        map['cloudLinkName'],
        pulumi.decodeString,
      ),
      linkedCloud: pulumi.decodeOptionalInput(
        map['linkedCloud'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
