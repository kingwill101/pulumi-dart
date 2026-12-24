// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_group_query_response.dart';
import 'dynamic_group_status_response.dart';

/// Dynamic group metadata like queries and status.
class const DynamicGroupMetadataResponse({
  /// Memberships will be the union of all queries. Only one entry with USER resource is currently supported. Customers can create up to 100 dynamic groups.
  required final pulumi.Input<List<DynamicGroupQueryResponse>> queries,

  /// Status of the dynamic group.
  required final pulumi.Input<DynamicGroupStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queries':
          pulumi.Input.mapInputValue<
            List<DynamicGroupQueryResponse>,
            List<Map<String, dynamic>>
          >(
            queries,
            (value) =>
                pulumi.Input.encodeList<
                  DynamicGroupQueryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status':
          pulumi.Input.mapInputValue<
            DynamicGroupStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queries: pulumi.decodeInput(
        map['queries'],
        (value) =>
            pulumi.decodeObjectList(value, DynamicGroupQueryResponse.fromMap),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        DynamicGroupStatusResponse.fromMap,
      ),
    );
  }
}
