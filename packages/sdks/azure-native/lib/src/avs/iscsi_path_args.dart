// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_iscsi_path_args_doc}
/// The set of arguments for IscsiPath.
/// {@endtemplate}
/// {@macro pulumi_avs_iscsi_path_args_doc}
class const IscsiPathArgs({
  /// CIDR Block for iSCSI path.
  required final pulumi.Input<String> networkBlock,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkBlock': networkBlock,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkBlock: pulumi.decodeInput(
        map['networkBlock'],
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
