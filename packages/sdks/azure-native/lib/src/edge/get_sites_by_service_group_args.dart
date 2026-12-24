// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_sites_by_service_group_args_doc}
/// Arguments for getSitesByServiceGroup.
/// {@endtemplate}
/// {@macro pulumi_edge_get_sites_by_service_group_args_doc}
class const GetSitesByServiceGroupArgs({
  /// The name of the service group
  required final pulumi.Input<String> servicegroupName,

  /// The name of the Site
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'servicegroupName': servicegroupName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      servicegroupName: pulumi.decodeInput(
        map['servicegroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
