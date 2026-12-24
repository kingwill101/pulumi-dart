// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlanScanSetting({
  /// Malware scanner used for the scan setting.
  required final pulumi.Input<String> malwareScanner,

  /// Resource types to scan.
  required final pulumi.Input<List<String>> resourceTypes,

  /// ARN of the IAM role used by the scanner.
  required final pulumi.Input<String> scannerRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'malwareScanner': malwareScanner,
      'resourceTypes': resourceTypes,
      'scannerRoleArn': scannerRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      malwareScanner: pulumi.decodeInput(
        map['malwareScanner'],
        pulumi.decodeString,
      ),
      resourceTypes: pulumi.decodeInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scannerRoleArn: pulumi.decodeInput(
        map['scannerRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
