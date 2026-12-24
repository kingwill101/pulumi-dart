// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_vcenter_controller_args_doc}
/// The set of arguments for VcenterController.
/// {@endtemplate}
/// {@macro pulumi_offazure_vcenter_controller_args_doc}
class const VcenterControllerArgs({
  /// Gets or sets the FQDN/IPAddress of the vCenter.
  final pulumi.Input<String?>? fqdn,

  /// Gets or sets the friendly name of the vCenter.
  final pulumi.Input<String?>? friendlyName,

  /// Gets or sets the port of the vCenter.
  final pulumi.Input<String?>? port,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the run as account ID of the vCenter.
  final pulumi.Input<String?>? runAsAccountId,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// VCenters name
  final pulumi.Input<String?>? vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'friendlyName': ?friendlyName,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'runAsAccountId': ?runAsAccountId,
      'siteName': siteName,
      'vcenterName': ?vcenterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      vcenterName: pulumi.decodeOptionalInput(
        map['vcenterName'],
        pulumi.decodeString,
      ),
    );
  }
}
