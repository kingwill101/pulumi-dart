// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_live_view_instance_response.dart';
import 'application_live_view_resource_requests_response.dart';

/// Application Live View properties payload
class const ApplicationLiveViewComponentResponse({
  /// Collection of instances belong to Application Live View.
  required final pulumi.Input<List<ApplicationLiveViewInstanceResponse>>
  instances,

  /// Name of the component.
  required final pulumi.Input<dynamic> name,

  /// The requested resource quantity for required CPU and Memory.
  required final pulumi.Input<ApplicationLiveViewResourceRequestsResponse>
  resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<ApplicationLiveViewInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationLiveViewInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'resourceRequests':
          pulumi.Input.mapInputValue<
            ApplicationLiveViewResourceRequestsResponse,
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
          ApplicationLiveViewInstanceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], (value) => value),
      resourceRequests: pulumi.decodeObjectInput(
        map['resourceRequests'],
        ApplicationLiveViewResourceRequestsResponse.fromMap,
      ),
    );
  }
}
