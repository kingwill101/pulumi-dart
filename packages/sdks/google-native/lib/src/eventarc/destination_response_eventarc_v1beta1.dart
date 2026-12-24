// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_service_response.dart';

/// Represents a target of an invocation over HTTP.
class const DestinationResponseEventarcV1beta1({
  /// Cloud Run fully-managed service that receives the events. The service should be running in the same project as the trigger.
  required final pulumi.Input<CloudRunServiceResponse> cloudRunService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunService':
          pulumi.Input.mapInputValue<
            CloudRunServiceResponse,
            Map<String, dynamic>
          >(cloudRunService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunService: pulumi.decodeObjectInput(
        map['cloudRunService'],
        CloudRunServiceResponse.fromMap,
      ),
    );
  }
}
