// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_state_enum_value_response.dart';

/// Definition of Monitoring
class const MonitoringResponse({
  /// &lt;p&gt;Indicates whether detailed monitoring is enabled. Otherwise, basic monitoring is enabled.&lt;/p&gt;
  final pulumi.Input<MonitoringStateEnumValueResponse?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringStateEnumValueResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        MonitoringStateEnumValueResponse.fromMap,
      ),
    );
  }
}
