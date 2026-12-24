// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for how to query telemetry on a Service.
class const Telemetry({
  /// The full name of the resource that defines this service. Formatted as described in https://cloud.google.com/apis/design/resource_names.
  final pulumi.Input<String?>? resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceName': ?resourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
