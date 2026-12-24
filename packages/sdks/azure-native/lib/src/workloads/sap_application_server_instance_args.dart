// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_sap_application_server_instance_args_doc}
/// The set of arguments for SapApplicationServerInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_sap_application_server_instance_args_doc}
class const SapApplicationServerInstanceArgs({
  /// The name of SAP Application Server instance resource.
  final pulumi.Input<String?>? applicationInstanceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Virtual Instances for SAP solutions resource
  required final pulumi.Input<String> sapVirtualInstanceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInstanceName': ?applicationInstanceName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sapVirtualInstanceName': sapVirtualInstanceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInstanceName: pulumi.decodeOptionalInput(
        map['applicationInstanceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
