// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceHealthCheckCustomConfig({
  /// The number of 30-second intervals that you want service discovery to wait before it changes the health status of a service instance.  Maximum value of 10.
  required final pulumi.Input<int> failureThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'failureThreshold': failureThreshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureThreshold: pulumi.decodeInput(
        map['failureThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
