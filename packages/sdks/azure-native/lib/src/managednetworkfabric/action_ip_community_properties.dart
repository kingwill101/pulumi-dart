// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_community_id_list.dart';

/// IP Community Properties.
class const ActionIpCommunityProperties({
  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdList?>? add,

  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdList?>? delete,

  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdList?>? set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdList,
            Map<String, dynamic>
          >(add, (value) => value.toMap()),
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdList,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'set':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdList,
            Map<String, dynamic>
          >(set, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalObjectInput(
        map['add'],
        IpCommunityIdList.fromMap,
      ),
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        IpCommunityIdList.fromMap,
      ),
      set: pulumi.decodeOptionalObjectInput(
        map['set'],
        IpCommunityIdList.fromMap,
      ),
    );
  }
}
