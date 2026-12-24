// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of enrollment properties.
class const EnrollmentProperties({
  /// ARM resource identifier of the service group associated with this usage plan.
  required final pulumi.Input<String> serviceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceGroupId': serviceGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceGroupId: pulumi.decodeInput(
        map['serviceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
