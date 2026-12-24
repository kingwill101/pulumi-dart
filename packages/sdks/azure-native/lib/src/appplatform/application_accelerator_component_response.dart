// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_accelerator_instance_response.dart';
import 'application_accelerator_resource_requests_response.dart';

class const ApplicationAcceleratorComponentResponse({
  required final pulumi.Input<List<ApplicationAcceleratorInstanceResponse>>
  instances,
  required final pulumi.Input<String> name,
  final pulumi.Input<ApplicationAcceleratorResourceRequestsResponse?>?
  resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<ApplicationAcceleratorInstanceResponse>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAcceleratorInstanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationAcceleratorResourceRequestsResponse,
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
          ApplicationAcceleratorInstanceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        ApplicationAcceleratorResourceRequestsResponse.fromMap,
      ),
    );
  }
}
