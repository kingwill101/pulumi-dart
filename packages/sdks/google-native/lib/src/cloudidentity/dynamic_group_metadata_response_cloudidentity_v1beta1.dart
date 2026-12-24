// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_group_query_response_cloudidentity_v1beta1.dart';
import 'dynamic_group_status_response_cloudidentity_v1beta1.dart';

/// Dynamic group metadata like queries and status.
class const DynamicGroupMetadataResponseCloudidentityV1beta1({
  /// Memberships will be the union of all queries. Only one entry with USER resource is currently supported. Customers can create up to 100 dynamic groups.
  required final pulumi.Input<
    List<DynamicGroupQueryResponseCloudidentityV1beta1>
  >
  queries,

  /// Status of the dynamic group.
  required final pulumi.Input<DynamicGroupStatusResponseCloudidentityV1beta1>
  status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queries':
          pulumi.Input.mapInputValue<
            List<DynamicGroupQueryResponseCloudidentityV1beta1>,
            List<Map<String, dynamic>>
          >(
            queries,
            (value) =>
                pulumi.Input.encodeList<
                  DynamicGroupQueryResponseCloudidentityV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status':
          pulumi.Input.mapInputValue<
            DynamicGroupStatusResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queries: pulumi.decodeInput(
        map['queries'],
        (value) => pulumi.decodeObjectList(
          value,
          DynamicGroupQueryResponseCloudidentityV1beta1.fromMap,
        ),
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        DynamicGroupStatusResponseCloudidentityV1beta1.fromMap,
      ),
    );
  }
}
