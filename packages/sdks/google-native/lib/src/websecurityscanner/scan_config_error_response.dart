// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a custom error message used by CreateScanConfig and UpdateScanConfig APIs when scan configuration validation fails. It is also reported as part of a ScanRunErrorTrace message if scan validation fails due to a scan configuration error.
class const ScanConfigErrorResponse({
  /// Indicates the reason code for a configuration failure.
  required final pulumi.Input<String> code,

  /// Indicates the full name of the ScanConfig field that triggers this error, for example "scan_config.max_qps". This field is provided for troubleshooting purposes only and its actual value can change in the future.
  required final pulumi.Input<String> fieldName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'fieldName': fieldName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
    );
  }
}
