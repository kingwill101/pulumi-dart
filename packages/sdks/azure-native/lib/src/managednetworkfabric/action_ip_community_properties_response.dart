// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_community_id_list_response.dart';

/// IP Community Properties.
class const ActionIpCommunityPropertiesResponse({
  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdListResponse?>? add,

  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdListResponse?>? delete,

  /// List of IP Community IDs.
  final pulumi.Input<IpCommunityIdListResponse?>? set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdListResponse,
            Map<String, dynamic>
          >(add, (value) => value.toMap()),
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdListResponse,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'set':
          ?pulumi.Input.mapOptionalInputValue<
            IpCommunityIdListResponse,
            Map<String, dynamic>
          >(set, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalObjectInput(
        map['add'],
        IpCommunityIdListResponse.fromMap,
      ),
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        IpCommunityIdListResponse.fromMap,
      ),
      set: pulumi.decodeOptionalObjectInput(
        map['set'],
        IpCommunityIdListResponse.fromMap,
      ),
    );
  }
}
