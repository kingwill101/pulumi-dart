// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scale and concurrency settings for the HTTP trigger.
class const FunctionsScaleAndConcurrencyTriggersHttpResponse({
  /// The maximum number of concurrent HTTP trigger invocations per instance.
  final pulumi.Input<int?>? perInstanceConcurrency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'perInstanceConcurrency': ?perInstanceConcurrency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      perInstanceConcurrency: pulumi.decodeOptionalInput(
        map['perInstanceConcurrency'],
        pulumi.decodeInt,
      ),
    );
  }
}
