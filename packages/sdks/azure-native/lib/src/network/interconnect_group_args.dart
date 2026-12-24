// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subgroup_profile.dart';

/// {@template pulumi_network_interconnect_group_args_doc}
/// The set of arguments for InterconnectGroup.
/// {@endtemplate}
/// {@macro pulumi_network_interconnect_group_args_doc}
class const InterconnectGroupArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the interconnect group.
  final pulumi.Input<String?>? interconnectGroupName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Scope of interconnect group resource.
  final pulumi.Input<dynamic>? scope,

  /// The subgroup profile of the interconnect group resource.
  required final pulumi.Input<SubgroupProfile> subgroupProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'interconnectGroupName': ?interconnectGroupName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'subgroupProfile':
          pulumi.Input.mapInputValue<SubgroupProfile, Map<String, dynamic>>(
            subgroupProfile,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      interconnectGroupName: pulumi.decodeOptionalInput(
        map['interconnectGroupName'],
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
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      subgroupProfile: pulumi.decodeObjectInput(
        map['subgroupProfile'],
        SubgroupProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
