// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'graph_apicompute_regional_service_resource_response.dart';

/// Properties for GraphAPIComputeServiceResource.
class const GraphAPIComputeServiceResourcePropertiesResponse({
  /// Time of the last state change (ISO-8601 format).
  required final pulumi.Input<String> creationTime,

  /// GraphAPICompute endpoint for the service.
  final pulumi.Input<String?>? graphApiComputeEndpoint,

  /// Instance count for the service.
  final pulumi.Input<int?>? instanceCount,

  /// Instance type for the service.
  final pulumi.Input<String?>? instanceSize,

  /// An array that contains all of the locations for the service.
  required final pulumi.Input<
    List<GraphAPIComputeRegionalServiceResourceResponse>
  >
  locations,

  /// ServiceType for the service.
  /// Expected value is 'GraphAPICompute'.
  required final pulumi.Input<String> serviceType,

  /// Describes the status of a service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': creationTime,
      'graphApiComputeEndpoint': ?graphApiComputeEndpoint,
      'instanceCount': ?instanceCount,
      'instanceSize': ?instanceSize,
      'locations':
          pulumi.Input.mapInputValue<
            List<GraphAPIComputeRegionalServiceResourceResponse>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  GraphAPIComputeRegionalServiceResourceResponse,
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
      graphApiComputeEndpoint: pulumi.decodeOptionalInput(
        map['graphApiComputeEndpoint'],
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
          GraphAPIComputeRegionalServiceResourceResponse.fromMap,
        ),
      ),
      serviceType: pulumi.decodeInput(map['serviceType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
