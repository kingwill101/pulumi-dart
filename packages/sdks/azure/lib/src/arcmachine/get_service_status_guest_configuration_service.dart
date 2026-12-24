// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceStatusGuestConfigurationService({
  /// The behavior of the service when the Arc-enabled machine starts up.
  required final pulumi.Input<String> startupType,

  /// The current status of the service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startupType': startupType, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startupType: pulumi.decodeInput(map['startupType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
