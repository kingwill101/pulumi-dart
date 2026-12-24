// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_edge_action_version_args_doc}
/// The set of arguments for EdgeActionVersion.
/// {@endtemplate}
/// {@macro pulumi_cdn_edge_action_version_args_doc}
class const EdgeActionVersionArgs({
  /// The deployment type
  required final pulumi.Input<dynamic> deploymentType,

  /// The name of the Edge Action
  required final pulumi.Input<String> edgeActionName,

  /// The active state
  required final pulumi.Input<dynamic> isDefaultVersion,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the Edge Action version
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentType': deploymentType,
      'edgeActionName': edgeActionName,
      'isDefaultVersion': isDefaultVersion,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        (value) => value,
      ),
      edgeActionName: pulumi.decodeInput(
        map['edgeActionName'],
        pulumi.decodeString,
      ),
      isDefaultVersion: pulumi.decodeInput(
        map['isDefaultVersion'],
        (value) => value,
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
