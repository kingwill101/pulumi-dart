// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerTumblingWindowRetry({
  /// The maximum retry attempts if the pipeline run failed.
  required final pulumi.Input<int> count,

  /// The Interval in seconds between each retry if the pipeline run failed. Defaults to `30`.
  final pulumi.Input<int?>? interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'interval': ?interval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
    );
  }
}
