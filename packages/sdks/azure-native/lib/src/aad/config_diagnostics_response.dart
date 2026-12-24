// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_diagnostics_validator_result_response.dart';

/// Configuration Diagnostics
class const ConfigDiagnosticsResponse({
  /// Last domain configuration diagnostics DateTime
  final pulumi.Input<String?>? lastExecuted,

  /// List of Configuration Diagnostics validator results.
  final pulumi.Input<List<ConfigDiagnosticsValidatorResultResponse>?>?
  validatorResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastExecuted': ?lastExecuted,
      'validatorResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigDiagnosticsValidatorResultResponse>,
            List<Map<String, dynamic>>
          >(
            validatorResults,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigDiagnosticsValidatorResultResponse,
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
          ConfigDiagnosticsValidatorResultResponse.fromMap,
        ),
      ),
    );
  }
}
