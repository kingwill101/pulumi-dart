// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiOnlineEvaluatorCloudObservabilityOpenTelemetry({
  /// Defines which version of the OTel Semantic Convention the data
  /// follows. Can be "1.39.0" or newer.
  required final pulumi.Input<String> semconvVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'semconvVersion': semconvVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      semconvVersion: pulumi.decodeInput(
        map['semconvVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
