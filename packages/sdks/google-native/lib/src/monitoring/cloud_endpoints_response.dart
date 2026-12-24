// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Endpoints service. Learn more at https://cloud.google.com/endpoints.
class const CloudEndpointsResponse({
  /// The name of the Cloud Endpoints service underlying this service. Corresponds to the service resource label in the api monitored resource (https://cloud.google.com/monitoring/api/resources#tag_api).
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
