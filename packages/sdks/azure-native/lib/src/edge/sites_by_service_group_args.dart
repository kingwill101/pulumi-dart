// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_properties.dart';

/// {@template pulumi_edge_sites_by_service_group_args_doc}
/// The set of arguments for SitesByServiceGroup.
/// {@endtemplate}
/// {@macro pulumi_edge_sites_by_service_group_args_doc}
class const SitesByServiceGroupArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<SiteProperties?>? properties,

  /// The name of the service group
  required final pulumi.Input<String> servicegroupName,

  /// The name of the Site
  final pulumi.Input<String?>? siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SiteProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'servicegroupName': servicegroupName,
      'siteName': ?siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SiteProperties.fromMap,
      ),
      servicegroupName: pulumi.decodeInput(
        map['servicegroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
    );
  }
}
