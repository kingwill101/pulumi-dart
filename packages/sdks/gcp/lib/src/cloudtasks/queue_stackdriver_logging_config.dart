// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueStackdriverLoggingConfig({
  /// Specifies the fraction of operations to write to Stackdriver Logging.
  /// This field may contain any value between 0.0 and 1.0, inclusive. 0.0 is the
  /// default and means that no operations are logged.
  required final pulumi.Input<double> samplingRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'samplingRatio': samplingRatio};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      samplingRatio: pulumi.decodeInput(
        map['samplingRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
