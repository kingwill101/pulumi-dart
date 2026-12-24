// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_extended_community_id_list.dart';

/// IP Extended Community Properties.
class const ActionIpExtendedCommunityProperties({
  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdList?>? add,

  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdList?>? delete,

  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdList?>? set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdList,
            Map<String, dynamic>
          >(add, (value) => value.toMap()),
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdList,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'set':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdList,
            Map<String, dynamic>
          >(set, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalObjectInput(
        map['add'],
        IpExtendedCommunityIdList.fromMap,
      ),
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        IpExtendedCommunityIdList.fromMap,
      ),
      set: pulumi.decodeOptionalObjectInput(
        map['set'],
        IpExtendedCommunityIdList.fromMap,
      ),
    );
  }
}
