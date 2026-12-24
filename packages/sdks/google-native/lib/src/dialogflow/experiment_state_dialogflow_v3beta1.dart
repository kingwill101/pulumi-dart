import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the experiment. Transition triggered by Experiments.StartExperiment: DRAFT-&gt;RUNNING. Transition triggered by Experiments.CancelExperiment: DRAFT-&gt;DONE or RUNNING-&gt;DONE.
enum ExperimentStateDialogflowV3beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  draft("DRAFT"),
  running("RUNNING"),
  done("DONE"),
  rolloutFailed("ROLLOUT_FAILED");

  static ExperimentStateDialogflowV3beta1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "DRAFT" => .draft,
        "RUNNING" => .running,
        "DONE" => .done,
        "ROLLOUT_FAILED" => .rolloutFailed,
        _ => throw ArgumentError(
          'Unknown ExperimentStateDialogflowV3beta1 value: $value',
        ),
      };
}
