import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the experiment. Transition triggered by Experiments.StartExperiment: DRAFT-&gt;RUNNING. Transition triggered by Experiments.CancelExperiment: DRAFT-&gt;DONE or RUNNING-&gt;DONE.
enum ExperimentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  draft("DRAFT"),
  running("RUNNING"),
  done("DONE"),
  rolloutFailed("ROLLOUT_FAILED");

  static ExperimentState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "DRAFT" => .draft,
    "RUNNING" => .running,
    "DONE" => .done,
    "ROLLOUT_FAILED" => .rolloutFailed,
    _ => throw ArgumentError('Unknown ExperimentState value: $value'),
  };
}
