// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'materialized_views_builder_regional_service_resource_response.dart';

/// Properties for MaterializedViewsBuilderServiceResource.
class const MaterializedViewsBuilderServiceResourcePropertiesResponse({
  /// Time of the last state change (ISO-8601 format).
  required final pulumi.Input<String> creationTime,

  /// Instance count for the service.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type for the service.
  final pulumi.Input<String?>? instanceSize,

  /// An array that contains all of the locations for the service.
  required final pulumi.Input<
    List<MaterializedViewsBuilderRegionalServiceResourceResponse>
  >
  locations,

  /// ServiceType for the service.
  /// Expected value is 'MaterializedViewsBuilder'.
  required final pulumi.Input<String> serviceType,

  /// Describes the status of a service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'instanceCount': ?instanceCount,
      'instanceSize': ?instanceSize,
      'locations':
          pulumi.Input.mapInputValue<
            List<MaterializedViewsBuilderRegionalServiceResourceResponse>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  MaterializedViewsBuilderRegionalServiceResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceType': serviceType,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSize: pulumi.decodeOptionalInput(
        map['instanceSize'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(
          value,
          MaterializedViewsBuilderRegionalServiceResourceResponse.fromMap,
        ),
      ),
      serviceType: pulumi.decodeInput(map['serviceType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
