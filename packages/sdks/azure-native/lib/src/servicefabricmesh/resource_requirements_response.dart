// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_limits_response.dart';
import 'resource_requests_response.dart';

/// This type describes the resource requirements for a container or a service.
class const ResourceRequirementsResponse({
  /// Describes the maximum limits on the resources for a given container.
  final pulumi.Input<ResourceLimitsResponse?>? limits,

  /// Describes the requested resources for a given container.
  required final pulumi.Input<ResourceRequestsResponse> requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLimitsResponse,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'requests':
          pulumi.Input.mapInputValue<
            ResourceRequestsResponse,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceLimitsResponse.fromMap,
      ),
      requests: pulumi.decodeObjectInput(
        map['requests'],
        ResourceRequestsResponse.fromMap,
      ),
    );
  }
}
