// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_registry_instance_response.dart';
import 'service_registry_resource_requests_response.dart';

/// Service Registry properties payload
class const ServiceRegistryPropertiesResponse({
  /// Collection of instances belong to Service Registry.
  required final pulumi.Input<List<ServiceRegistryInstanceResponse>> instances,

  /// State of the Service Registry.
  required final pulumi.Input<String> provisioningState,

  /// The requested resource quantity for required CPU and Memory.
  required final pulumi.Input<ServiceRegistryResourceRequestsResponse>
  resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<ServiceRegistryInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceRegistryInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceRequests':
          pulumi.Input.mapInputValue<
            ServiceRegistryResourceRequestsResponse,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceRegistryInstanceResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceRequests: pulumi.decodeObjectInput(
        map['resourceRequests'],
        ServiceRegistryResourceRequestsResponse.fromMap,
      ),
    );
  }
}
