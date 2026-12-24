// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  /// ID of the project that produces and owns this service.
  final String? producerProjectId,

  /// The name of the service. See the [overview](https://cloud.google.com/service-infrastructure/docs/overview) for naming requirements.
  final String? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'producerProjectId': ?producerProjectId,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      producerProjectId: pulumi.decodeOptional(
        map['producerProjectId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
