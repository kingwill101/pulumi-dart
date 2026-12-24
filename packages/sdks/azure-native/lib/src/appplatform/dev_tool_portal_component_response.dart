// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_tool_portal_instance_response.dart';
import 'dev_tool_portal_resource_requests_response.dart';

class const DevToolPortalComponentResponse({
  /// Collection of instances belong to Dev Tool Portal.
  required final pulumi.Input<List<DevToolPortalInstanceResponse>> instances,
  required final pulumi.Input<String> name,

  /// The requested resource quantity for required CPU and Memory.
  required final pulumi.Input<DevToolPortalResourceRequestsResponse>
  resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<DevToolPortalInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  DevToolPortalInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'resourceRequests':
          pulumi.Input.mapInputValue<
            DevToolPortalResourceRequestsResponse,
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
          DevToolPortalInstanceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceRequests: pulumi.decodeObjectInput(
        map['resourceRequests'],
        DevToolPortalResourceRequestsResponse.fromMap,
      ),
    );
  }
}
