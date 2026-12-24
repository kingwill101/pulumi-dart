// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_extended_community_id_list_response.dart';

/// IP Extended Community Properties.
class const ActionIpExtendedCommunityPropertiesResponse({
  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdListResponse?>? add,

  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdListResponse?>? delete,

  /// List of IP Extended Community IDs.
  final pulumi.Input<IpExtendedCommunityIdListResponse?>? set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'add':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdListResponse,
            Map<String, dynamic>
          >(add, (value) => value.toMap()),
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdListResponse,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'set':
          ?pulumi.Input.mapOptionalInputValue<
            IpExtendedCommunityIdListResponse,
            Map<String, dynamic>
          >(set, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalObjectInput(
        map['add'],
        IpExtendedCommunityIdListResponse.fromMap,
      ),
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        IpExtendedCommunityIdListResponse.fromMap,
      ),
      set: pulumi.decodeOptionalObjectInput(
        map['set'],
        IpExtendedCommunityIdListResponse.fromMap,
      ),
    );
  }
}
