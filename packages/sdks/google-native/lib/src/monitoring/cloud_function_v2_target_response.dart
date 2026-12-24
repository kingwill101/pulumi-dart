// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitored_resource_response_monitoring_v3.dart';

/// A Synthetic Monitor deployed to a Cloud Functions V2 instance.
class const CloudFunctionV2TargetResponse({
  /// The cloud_run_revision Monitored Resource associated with the GCFv2. The Synthetic Monitor execution results (metrics, logs, and spans) are reported against this Monitored Resource. This field is output only.
  required final pulumi.Input<MonitoredResourceResponseMonitoringV3>
  cloudRunRevision,

  /// Fully qualified GCFv2 resource name i.e. projects/{project}/locations/{location}/functions/{function} Required.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudRunRevision':
          pulumi.Input.mapInputValue<
            MonitoredResourceResponseMonitoringV3,
            Map<String, dynamic>
          >(cloudRunRevision, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRunRevision: pulumi.decodeObjectInput(
        map['cloudRunRevision'],
        MonitoredResourceResponseMonitoringV3.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
