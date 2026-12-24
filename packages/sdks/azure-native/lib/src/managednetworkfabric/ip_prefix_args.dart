// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_prefix_rule.dart';

/// {@template pulumi_managednetworkfabric_ip_prefix_args_doc}
/// The set of arguments for IpPrefix.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_ip_prefix_args_doc}
class const IpPrefixArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Name of the IP Prefix.
  final pulumi.Input<String?>? ipPrefixName,

  /// The list of IP Prefix Rules.
  required final pulumi.Input<List<IpPrefixRule>> ipPrefixRules,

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
      'ipPrefixName': ?ipPrefixName,
      'ipPrefixRules':
          pulumi.Input.mapInputValue<
            List<IpPrefixRule>,
            List<Map<String, dynamic>>
          >(
            ipPrefixRules,
            (value) =>
                pulumi.Input.encodeList<IpPrefixRule, Map<String, dynamic>>(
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
      ipPrefixName: pulumi.decodeOptionalInput(
        map['ipPrefixName'],
        pulumi.decodeString,
      ),
      ipPrefixRules: pulumi.decodeInput(
        map['ipPrefixRules'],
        (value) => pulumi.decodeObjectList(value, IpPrefixRule.fromMap),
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
