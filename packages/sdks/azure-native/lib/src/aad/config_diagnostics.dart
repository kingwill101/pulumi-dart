// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_diagnostics_validator_result.dart';

/// Configuration Diagnostics
class const ConfigDiagnostics({
  /// Last domain configuration diagnostics DateTime
  final pulumi.Input<String?>? lastExecuted,

  /// List of Configuration Diagnostics validator results.
  final pulumi.Input<List<ConfigDiagnosticsValidatorResult>?>? validatorResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastExecuted': ?lastExecuted,
      'validatorResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigDiagnosticsValidatorResult>,
            List<Map<String, dynamic>>
          >(
            validatorResults,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigDiagnosticsValidatorResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastExecuted: pulumi.decodeOptionalInput(
        map['lastExecuted'],
        pulumi.decodeString,
      ),
      validatorResults: pulumi.decodeOptionalInput(
        map['validatorResults'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigDiagnosticsValidatorResult.fromMap,
        ),
      ),
    );
  }
}
