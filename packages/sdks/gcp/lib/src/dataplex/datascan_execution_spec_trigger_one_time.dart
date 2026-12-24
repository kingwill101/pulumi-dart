// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanExecutionSpecTriggerOneTime({
  /// Time to live for the DataScan and its results after the one-time run completes. Accepts a string with a unit suffix 's' (e.g., '7200s'). Default is 24 hours. Ranges between 0 and 31536000 seconds (1 year).
  final pulumi.Input<String?>? ttlAfterScanCompletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ttlAfterScanCompletion': ?ttlAfterScanCompletion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ttlAfterScanCompletion: pulumi.decodeOptionalInput(
        map['ttlAfterScanCompletion'],
        pulumi.decodeString,
      ),
    );
  }
}
