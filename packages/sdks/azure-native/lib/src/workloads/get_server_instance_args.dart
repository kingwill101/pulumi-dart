// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_server_instance_args_doc}
/// Arguments for getServerInstance.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_server_instance_args_doc}
class const GetServerInstanceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the discovery site resource for SAP Migration.
  required final pulumi.Input<String> sapDiscoverySiteName,

  /// The name of SAP Instance resource for SAP Migration.
  required final pulumi.Input<String> sapInstanceName,

  /// The name of the Server instance resource for SAP Migration.
  required final pulumi.Input<String> serverInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sapDiscoverySiteName': sapDiscoverySiteName,
      'sapInstanceName': sapInstanceName,
      'serverInstanceName': serverInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sapDiscoverySiteName: pulumi.decodeInput(
        map['sapDiscoverySiteName'],
        pulumi.decodeString,
      ),
      sapInstanceName: pulumi.decodeInput(
        map['sapInstanceName'],
        pulumi.decodeString,
      ),
      serverInstanceName: pulumi.decodeInput(
        map['serverInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
