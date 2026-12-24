// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remediation_configuration_execution_controls_ssm_controls.dart';

class const RemediationConfigurationExecutionControls({
  /// Configuration block for SSM controls. See below.
  final pulumi.Input<RemediationConfigurationExecutionControlsSsmControls?>?
  ssmControls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ssmControls':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationConfigurationExecutionControlsSsmControls,
            Map<String, dynamic>
          >(ssmControls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ssmControls: pulumi.decodeOptionalObjectInput(
        map['ssmControls'],
        RemediationConfigurationExecutionControlsSsmControls.fromMap,
      ),
    );
  }
}
