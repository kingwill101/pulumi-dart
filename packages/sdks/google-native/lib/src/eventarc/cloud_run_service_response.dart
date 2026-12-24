// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Cloud Run service destination.
class const CloudRunServiceResponse({
  /// Optional. The relative path on the Cloud Run service the events should be sent to. The value must conform to the definition of URI path segment (section 3.3 of RFC2396). Examples: "/route", "route", "route/subroute".
  required final pulumi.Input<String> path,

  /// The region the Cloud Run service is deployed in.
  required final pulumi.Input<String> region,

  /// The name of the Cloud run service being addressed. See https://cloud.google.com/run/docs/reference/rest/v1/namespaces.services. Only services located in the same project of the trigger object can be addressed.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'region': region,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
