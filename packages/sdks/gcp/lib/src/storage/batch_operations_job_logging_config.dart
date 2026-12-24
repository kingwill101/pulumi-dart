// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobLoggingConfig({
  /// States in which Action are logged.If empty, no logs are generated.
  /// Possible values include `SUCCEEDED`, `FAILED`.
  /// See [LoggingConfig](https://cloud.google.com/storage/docs/batch-operations/reference/rest/v1/projects.locations.jobs#LoggingConfig) for allowed values.
  required final pulumi.Input<List<String>> logActionStates,

  /// Specifies the actions to be logged.
  /// Possible values include `TRANSFORM`.
  /// See [LoggingConfig](https://cloud.google.com/storage/docs/batch-operations/reference/rest/v1/projects.locations.jobs#LoggingConfig) for allowed values.
  required final pulumi.Input<List<String>> logActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logActionStates': logActionStates,
      'logActions': logActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logActionStates: pulumi.decodeInput(
        map['logActionStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logActions: pulumi.decodeInput(
        map['logActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
