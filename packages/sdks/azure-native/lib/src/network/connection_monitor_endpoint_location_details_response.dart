// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection monitor endpoint location details only being used for 'AzureArcNetwork' type endpoints, which contains the region details.
class const ConnectionMonitorEndpointLocationDetailsResponse({
  /// Region for connection monitor endpoint.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
