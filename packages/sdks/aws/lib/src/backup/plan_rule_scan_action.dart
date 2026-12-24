// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanRuleScanAction({
  /// Malware scanner to use for the scan action. Currently only `GUARDDUTY` is supported.
  required final pulumi.Input<String> malwareScanner,

  /// Scanning mode to use for the scan action. Valid values are `FULL_SCAN` and `INCREMENTAL_SCAN`.
  required final pulumi.Input<String> scanMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'malwareScanner': malwareScanner,
      'scanMode': scanMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      malwareScanner: pulumi.decodeInput(
        map['malwareScanner'],
        pulumi.decodeString,
      ),
      scanMode: pulumi.decodeInput(map['scanMode'], pulumi.decodeString),
    );
  }
}
