// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_guard_operation_detail.dart';

/// ResourceGuardProxyBase object, used in ResourceGuardProxyBaseResource
class const ResourceGuardProxyBase({
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lastUpdatedTime,
  final pulumi.Input<List<ResourceGuardOperationDetail>?>?
  resourceGuardOperationDetails,
  final pulumi.Input<String?>? resourceGuardResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'lastUpdatedTime': ?lastUpdatedTime,
      'resourceGuardOperationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceGuardOperationDetail>,
            List<Map<String, dynamic>>
          >(
            resourceGuardOperationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceGuardOperationDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGuardResourceId': ?resourceGuardResourceId,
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
          ResourceGuardOperationDetail.fromMap,
        ),
      ),
      resourceGuardResourceId: pulumi.decodeOptionalInput(
        map['resourceGuardResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
