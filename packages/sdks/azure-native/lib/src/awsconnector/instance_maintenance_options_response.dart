// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_auto_recovery_state_enum_value_response.dart';

/// Definition of InstanceMaintenanceOptions
class const InstanceMaintenanceOptionsResponse({
  /// &lt;p&gt;Provides information on the current automatic recovery behavior of your instance.&lt;/p&gt;
  final pulumi.Input<InstanceAutoRecoveryStateEnumValueResponse?>? autoRecovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRecovery':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAutoRecoveryStateEnumValueResponse,
            Map<String, dynamic>
          >(autoRecovery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRecovery: pulumi.decodeOptionalObjectInput(
        map['autoRecovery'],
        InstanceAutoRecoveryStateEnumValueResponse.fromMap,
      ),
    );
  }
}
