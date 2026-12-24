// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_network_members_get_network_members_args_doc}
/// Arguments for getNetworkMembers.
/// {@endtemplate}
/// {@macro pulumi_index_get_network_members_get_network_members_args_doc}
class const GetNetworkMembersArgs({
  /// ID the Network to list the members of.
  required final pulumi.Input<int> networkId,

  /// Filter members by status. May be used multiple times.
  final pulumi.Input<List<String>?>? withStatuses,

  /// Filter members by subnet. May be used multiple times.
  final pulumi.Input<List<String>?>? withSubnets,

  /// Filter members by type. May be used multiple times.
  final pulumi.Input<List<String>?>? withTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkId': networkId,
      'withStatuses': ?withStatuses,
      'withSubnets': ?withSubnets,
      'withTypes': ?withTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeInt),
      withStatuses: pulumi.decodeOptionalInput(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withSubnets: pulumi.decodeOptionalInput(
        map['withSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withTypes: pulumi.decodeOptionalInput(
        map['withTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
