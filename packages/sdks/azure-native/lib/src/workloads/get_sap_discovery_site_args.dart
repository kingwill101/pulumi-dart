// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_sap_discovery_site_args_doc}
/// Arguments for getSapDiscoverySite.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_sap_discovery_site_args_doc}
class const GetSapDiscoverySiteArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the discovery site resource for SAP Migration.
  required final pulumi.Input<String> sapDiscoverySiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sapDiscoverySiteName': sapDiscoverySiteName,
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
    );
  }
}
