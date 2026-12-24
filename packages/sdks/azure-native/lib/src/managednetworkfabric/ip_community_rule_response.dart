// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Community patchable properties.
class const IpCommunityRuleResponse({
  /// Action to be taken on the configuration. Example: Permit | Deny.
  required final pulumi.Input<String> action,

  /// List the community members of IP Community.
  required final pulumi.Input<List<String>> communityMembers,

  /// Sequence to insert to/delete from existing route. Prefix lists are evaluated starting with the lowest sequence number and continue down the list until a match is made. Once a match is made, the permit or deny statement is applied to that network and the rest of the list is ignored.
  required final pulumi.Input<double> sequenceNumber,

  /// Supported well known Community List.
  final pulumi.Input<List<String>?>? wellKnownCommunities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'communityMembers': communityMembers,
      'sequenceNumber': sequenceNumber,
      'wellKnownCommunities': ?wellKnownCommunities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      communityMembers: pulumi.decodeInput(
        map['communityMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeNumber,
      ),
      wellKnownCommunities: pulumi.decodeOptionalInput(
        map['wellKnownCommunities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
