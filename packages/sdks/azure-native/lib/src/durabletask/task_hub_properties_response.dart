// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Task Hub
class const TaskHubPropertiesResponse({
  /// URL of the durable task scheduler dashboard
  required final pulumi.Input<String> dashboardUrl,

  /// The status of the last operation
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardUrl': dashboardUrl,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardUrl: pulumi.decodeInput(
        map['dashboardUrl'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
