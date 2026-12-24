// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Interactive authoring capability type properties.
class const InteractiveQueryPropertiesResponse({
  /// The allowed idle time for interactive authoring.
  required final pulumi.Input<int> autoTerminationMinutes,

  /// The interactive authoring capability status. Must be one of InteractiveCapabilityStatus. The default value is 'Enabling'.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTerminationMinutes': autoTerminationMinutes,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTerminationMinutes: pulumi.decodeInput(
        map['autoTerminationMinutes'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
