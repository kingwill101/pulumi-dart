// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_guard_operation_detail_response.dart';

class const ResourceGuardProxyBaseResponse({
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lastUpdatedTime,
  final pulumi.Input<List<ResourceGuardOperationDetailResponse>?>?
  resourceGuardOperationDetails,
  required final pulumi.Input<String> resourceGuardResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'lastUpdatedTime': ?lastUpdatedTime,
      'resourceGuardOperationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceGuardOperationDetailResponse>,
            List<Map<String, dynamic>>
          >(
            resourceGuardOperationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGuardOperationDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGuardResourceId': resourceGuardResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      resourceGuardOperationDetails: pulumi.decodeOptionalInput(
        map['resourceGuardOperationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceGuardOperationDetailResponse.fromMap,
        ),
      ),
      resourceGuardResourceId: pulumi.decodeInput(
        map['resourceGuardResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
