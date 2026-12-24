// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_sap_instance_args_doc}
/// The set of arguments for SapInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_sap_instance_args_doc}
class const SapInstanceArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the discovery site resource for SAP Migration.
  required final pulumi.Input<String> sapDiscoverySiteName,

  /// The name of SAP Instance resource for SAP Migration.
  final pulumi.Input<String?>? sapInstanceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sapDiscoverySiteName': sapDiscoverySiteName,
      'sapInstanceName': ?sapInstanceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapDiscoverySiteName: pulumi.decodeInput(
        map['sapDiscoverySiteName'],
        pulumi.decodeString,
      ),
      sapInstanceName: pulumi.decodeOptionalInput(
        map['sapInstanceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
