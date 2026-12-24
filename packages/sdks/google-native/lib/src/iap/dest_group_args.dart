// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iap_v1_dest_group_args_doc}
/// The set of arguments for DestGroup.
/// {@endtemplate}
/// {@macro pulumi_iap_v1_dest_group_args_doc}
class const DestGroupArgs({
  /// Unordered list. List of CIDRs that this group applies to.
  final pulumi.Input<List<String>?>? cidrs,

  /// Unordered list. List of FQDNs that this group applies to.
  final pulumi.Input<List<String>?>? fqdns,
  final pulumi.Input<String?>? location,

  /// Immutable. Identifier for the TunnelDestGroup. Must be unique within the project and contain only lower case letters (a-z) and dashes (-).
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. The ID to use for the TunnelDestGroup, which becomes the final component of the resource name. This value must be 4-63 characters, and valid characters are `[a-z]-`.
  required final pulumi.Input<String> tunnelDestGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrs': ?cidrs,
      'fqdns': ?fqdns,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'tunnelDestGroupId': tunnelDestGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tunnelDestGroupId: pulumi.decodeInput(
        map['tunnelDestGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
