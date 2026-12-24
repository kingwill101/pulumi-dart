// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_sites_properties_global_communications_site.dart';

/// {@template pulumi_orbital_edge_site_args_doc}
/// The set of arguments for EdgeSite.
/// {@endtemplate}
/// {@macro pulumi_orbital_edge_site_args_doc}
class const EdgeSiteArgs({
  /// Edge site name.
  final pulumi.Input<String?>? edgeSiteName,

  /// A reference to global communications site.
  required final pulumi.Input<EdgeSitesPropertiesGlobalCommunicationsSite>
  globalCommunicationsSite,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeSiteName': ?edgeSiteName,
      'globalCommunicationsSite':
          pulumi.Input.mapInputValue<
            EdgeSitesPropertiesGlobalCommunicationsSite,
            Map<String, dynamic>
          >(globalCommunicationsSite, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeSiteName: pulumi.decodeOptionalInput(
        map['edgeSiteName'],
        pulumi.decodeString,
      ),
      globalCommunicationsSite: pulumi.decodeObjectInput(
        map['globalCommunicationsSite'],
        EdgeSitesPropertiesGlobalCommunicationsSite.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
