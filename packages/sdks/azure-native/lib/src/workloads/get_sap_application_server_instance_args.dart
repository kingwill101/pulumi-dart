// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_application_server_instance_args_doc}
/// Arguments for getSapApplicationServerInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_application_server_instance_args_doc}
class const GetSapApplicationServerInstanceArgs({
  /// The name of SAP Application Server instance resource.
  required final pulumi.Input<String> applicationInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Instances for SAP solutions resource
  required final pulumi.Input<String> sapVirtualInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInstanceName': applicationInstanceName,
      'resourceGroupName': resourceGroupName,
      'sapVirtualInstanceName': sapVirtualInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInstanceName: pulumi.decodeInput(
        map['applicationInstanceName'],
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
