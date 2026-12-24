// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_central_server_instance_args_doc}
/// Arguments for getSapCentralServerInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_central_server_instance_args_doc}
class const GetSapCentralServerInstanceArgs({
  /// Central Services Instance resource name string modeled as parameter for auto generation to work correctly.
  required final pulumi.Input<String> centralInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Instances for SAP solutions resource
  required final pulumi.Input<String> sapVirtualInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'centralInstanceName': centralInstanceName,
      'resourceGroupName': resourceGroupName,
      'sapVirtualInstanceName': sapVirtualInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      centralInstanceName: pulumi.decodeInput(
        map['centralInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapVirtualInstanceName: pulumi.decodeInput(
        map['sapVirtualInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
