// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_task_task_invocation_parameters_automation_parameters_parameter.dart';

class const MaintenanceWindowTaskTaskInvocationParametersAutomationParameters({
  /// The version of an Automation document to use during task execution.
  final pulumi.Input<String?>? documentVersion,

  /// The parameters for the RUN_COMMAND task execution. Documented below.
  final pulumi.Input<
    List<
      MaintenanceWindowTaskTaskInvocationParametersAutomationParametersParameter
    >?
  >?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documentVersion': ?documentVersion,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              MaintenanceWindowTaskTaskInvocationParametersAutomationParametersParameter
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowTaskTaskInvocationParametersAutomationParametersParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documentVersion: pulumi.decodeOptionalInput(
        map['documentVersion'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          MaintenanceWindowTaskTaskInvocationParametersAutomationParametersParameter
              .fromMap,
        ),
      ),
    );
  }
}
