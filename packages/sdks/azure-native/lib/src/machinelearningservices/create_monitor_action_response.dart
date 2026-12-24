// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_definition_response.dart';

class const CreateMonitorActionResponse({
  /// Expected value is 'CreateMonitor'.
  required final pulumi.Input<String> actionType,

  /// [Required] Defines the monitor.
  required final pulumi.Input<MonitorDefinitionResponse> monitorDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'monitorDefinition':
          pulumi.Input.mapInputValue<
            MonitorDefinitionResponse,
            Map<String, dynamic>
          >(monitorDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      monitorDefinition: pulumi.decodeObjectInput(
        map['monitorDefinition'],
        MonitorDefinitionResponse.fromMap,
      ),
    );
  }
}
