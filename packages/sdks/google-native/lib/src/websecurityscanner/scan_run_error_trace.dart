// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scan_config_error.dart';
import 'scan_run_error_trace_code.dart';

/// Output only. Defines an error trace message for a ScanRun.
class const ScanRunErrorTrace({
  /// Indicates the error reason code.
  final pulumi.Input<ScanRunErrorTraceCode?>? code,

  /// If the scan encounters TOO_MANY_HTTP_ERRORS, this field indicates the most common HTTP error code, if such is available. For example, if this code is 404, the scan has encountered too many NOT_FOUND responses.
  final pulumi.Input<int?>? mostCommonHttpErrorCode,

  /// If the scan encounters SCAN_CONFIG_ISSUE error, this field has the error message encountered during scan configuration validation that is performed before each scan run.
  final pulumi.Input<ScanConfigError?>? scanConfigError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<ScanRunErrorTraceCode, String>(
            code,
            (value) => value.wireValue,
          ),
      'mostCommonHttpErrorCode': ?mostCommonHttpErrorCode,
      'scanConfigError':
          ?pulumi.Input.mapOptionalInputValue<
            ScanConfigError,
            Map<String, dynamic>
          >(scanConfigError, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeEnumOptionalInput(
        map['code'],
        ScanRunErrorTraceCode.fromValue,
      ),
      mostCommonHttpErrorCode: pulumi.decodeOptionalInput(
        map['mostCommonHttpErrorCode'],
        pulumi.decodeInt,
      ),
      scanConfigError: pulumi.decodeOptionalObjectInput(
        map['scanConfigError'],
        ScanConfigError.fromMap,
      ),
    );
  }
}
