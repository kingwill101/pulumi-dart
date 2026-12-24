// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_vcenter_controller_args_doc}
/// Arguments for getVcenterController.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_vcenter_controller_args_doc}
class const GetVcenterControllerArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// VCenters name
  required final pulumi.Input<String> vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
      'vcenterName': vcenterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      vcenterName: pulumi.decodeInput(map['vcenterName'], pulumi.decodeString),
    );
  }
}
