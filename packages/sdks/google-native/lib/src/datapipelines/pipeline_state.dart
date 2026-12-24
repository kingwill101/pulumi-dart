import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The state of the pipeline. When the pipeline is created, the state is set to 'PIPELINE_STATE_ACTIVE' by default. State changes can be requested by setting the state to stopping, paused, or resuming. State cannot be changed through UpdatePipeline requests.
enum PipelineState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  stateResuming("STATE_RESUMING"),
  stateActive("STATE_ACTIVE"),
  stateStopping("STATE_STOPPING"),
  stateArchived("STATE_ARCHIVED"),
  statePaused("STATE_PAUSED");

  static PipelineState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "STATE_RESUMING" => .stateResuming,
    "STATE_ACTIVE" => .stateActive,
    "STATE_STOPPING" => .stateStopping,
    "STATE_ARCHIVED" => .stateArchived,
    "STATE_PAUSED" => .statePaused,
    _ => throw ArgumentError('Unknown PipelineState value: $value'),
  };
}
