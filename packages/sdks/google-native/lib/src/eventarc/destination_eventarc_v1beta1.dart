// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_service.dart';

/// Represents a target of an invocation over HTTP.
class const DestinationEventarcV1beta1({
  /// Cloud Run fully-managed service that receives the events. The service should be running in the same project as the trigger.
  final pulumi.Input<CloudRunService?>? cloudRunService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunService':
          ?pulumi.Input.mapOptionalInputValue<
            CloudRunService,
            Map<String, dynamic>
          >(cloudRunService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunService: pulumi.decodeOptionalObjectInput(
        map['cloudRunService'],
        CloudRunService.fromMap,
      ),
    );
  }
}
