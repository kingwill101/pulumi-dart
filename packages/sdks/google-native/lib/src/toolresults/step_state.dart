import 'package:pulumi/pulumi.dart' as pulumi;

/// The initial state is IN_PROGRESS. The only legal state transitions are * IN_PROGRESS -&gt; COMPLETE A PRECONDITION_FAILED will be returned if an invalid transition is requested. It is valid to create Step with a state set to COMPLETE. The state can only be set to COMPLETE once. A PRECONDITION_FAILED will be returned if the state is set to COMPLETE multiple times. - In response: always set - In create/update request: optional
enum StepState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknownState("unknownState"),
  pending("pending"),
  inProgress("inProgress"),
  complete("complete");

  static StepState fromValue(String value) => switch (value) {
    "unknownState" => .unknownState,
    "pending" => .pending,
    "inProgress" => .inProgress,
    "complete" => .complete,
    _ => throw ArgumentError('Unknown StepState value: $value'),
  };
}
