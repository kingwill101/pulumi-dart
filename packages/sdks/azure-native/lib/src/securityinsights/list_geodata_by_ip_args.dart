// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_list_geodata_by_ip_args_doc}
/// Arguments for listGeodataByIp.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_list_geodata_by_ip_args_doc}
class const ListGeodataByIpArgs({
  /// Enrichment type
  required final pulumi.Input<String> enrichmentType,

  /// The dotted-decimal or colon-separated string representation of the IP address
  final pulumi.Input<String?>? ipAddress,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrichmentType': enrichmentType,
      'ipAddress': ?ipAddress,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrichmentType: pulumi.decodeInput(
        map['enrichmentType'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
