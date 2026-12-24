// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for writing logs to [Stackdriver Logging](https://cloud.google.com/logging/docs/).
class const StackdriverLoggingConfigCloudtasksV2beta3({
  /// Specifies the fraction of operations to write to [Stackdriver Logging](https://cloud.google.com/logging/docs/). This field may contain any value between 0.0 and 1.0, inclusive. 0.0 is the default and means that no operations are logged.
  final pulumi.Input<double?>? samplingRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'samplingRatio': ?samplingRatio};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      samplingRatio: pulumi.decodeOptionalInput(
        map['samplingRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
