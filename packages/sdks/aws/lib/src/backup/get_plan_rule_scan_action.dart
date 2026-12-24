// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlanRuleScanAction({
  /// Malware scanner used for the scan setting.
  required final pulumi.Input<String> malwareScanner,

  /// Mode of the malware scan.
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
