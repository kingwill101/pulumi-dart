// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_extended_community_rule.dart';

/// {@template pulumi_managednetworkfabric_ip_extended_community_args_doc}
/// The set of arguments for IpExtendedCommunity.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_ip_extended_community_args_doc}
class const IpExtendedCommunityArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the IP Extended Community.
  final pulumi.Input<String?>? ipExtendedCommunityName,

  /// List of IP Extended Community Rules.
  required final pulumi.Input<List<IpExtendedCommunityRule>>
  ipExtendedCommunityRules,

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
      'ipExtendedCommunityName': ?ipExtendedCommunityName,
      'ipExtendedCommunityRules':
          pulumi.Input.mapInputValue<
            List<IpExtendedCommunityRule>,
            List<Map<String, dynamic>>
          >(
            ipExtendedCommunityRules,
            (value) =>
                pulumi.Input.encodeList<
                  IpExtendedCommunityRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      ipExtendedCommunityName: pulumi.decodeOptionalInput(
        map['ipExtendedCommunityName'],
        pulumi.decodeString,
      ),
      ipExtendedCommunityRules: pulumi.decodeInput(
        map['ipExtendedCommunityRules'],
        (value) =>
            pulumi.decodeObjectList(value, IpExtendedCommunityRule.fromMap),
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
