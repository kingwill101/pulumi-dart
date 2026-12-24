// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PipelineSourceTriggerPropertiesResponse {
  /// The current status of the source trigger.
  final pulumi.Input<String> status;

  /// Creates a new [PipelineSourceTriggerPropertiesResponse].
  /// [status] The current status of the source trigger.
  new({pulumi.Input<String>? status})
    : status = status ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(status: pulumi.decodeInput(map['status'], pulumi.decodeString));
  }
}
