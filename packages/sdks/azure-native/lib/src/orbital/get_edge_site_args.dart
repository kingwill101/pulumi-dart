// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_get_edge_site_args_doc}
/// Arguments for getEdgeSite.
/// {@endtemplate}
/// {@macro pulumi_orbital_get_edge_site_args_doc}
class const GetEdgeSiteArgs({
  /// Edge site name.
  required final pulumi.Input<String> edgeSiteName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeSiteName': edgeSiteName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeSiteName: pulumi.decodeInput(
        map['edgeSiteName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
