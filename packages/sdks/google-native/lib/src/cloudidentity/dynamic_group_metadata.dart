// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_group_query.dart';

/// Dynamic group metadata like queries and status.
class const DynamicGroupMetadata({
  /// Memberships will be the union of all queries. Only one entry with USER resource is currently supported. Customers can create up to 100 dynamic groups.
  final pulumi.Input<List<DynamicGroupQuery>?>? queries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DynamicGroupQuery>,
            List<Map<String, dynamic>>
          >(
            queries,
            (value) =>
                pulumi.Input.encodeList<
                  DynamicGroupQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queries: pulumi.decodeOptionalInput(
        map['queries'],
        (value) => pulumi.decodeObjectList(value, DynamicGroupQuery.fromMap),
      ),
    );
  }
}
