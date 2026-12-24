// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_community_rule.dart';

/// {@template pulumi_managednetworkfabric_ip_community_args_doc}
/// The set of arguments for IpCommunity.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_ip_community_args_doc}
class const IpCommunityArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the IP Community.
  final pulumi.Input<String?>? ipCommunityName,

  /// List of IP Community Rules.
  required final pulumi.Input<List<IpCommunityRule>> ipCommunityRules,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'ipCommunityName': ?ipCommunityName,
      'ipCommunityRules':
          pulumi.Input.mapInputValue<
            List<IpCommunityRule>,
            List<Map<String, dynamic>>
          >(
            ipCommunityRules,
            (value) =>
                pulumi.Input.encodeList<IpCommunityRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      ipCommunityName: pulumi.decodeOptionalInput(
        map['ipCommunityName'],
        pulumi.decodeString,
      ),
      ipCommunityRules: pulumi.decodeInput(
        map['ipCommunityRules'],
        (value) => pulumi.decodeObjectList(value, IpCommunityRule.fromMap),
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
