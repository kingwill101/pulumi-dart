import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of this Artifact. This is a property of the Artifact, and does not imply or capture any ongoing process. This property is managed by clients (such as Vertex AI Pipelines), and the system does not prescribe or check the validity of state transitions.
enum ArtifactStateAiplatformV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  pending("PENDING"),
  live("LIVE");

  static ArtifactStateAiplatformV1beta1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "PENDING" => .pending,
        "LIVE" => .live,
        _ => throw ArgumentError(
          'Unknown ArtifactStateAiplatformV1beta1 value: $value',
        ),
      };
}
