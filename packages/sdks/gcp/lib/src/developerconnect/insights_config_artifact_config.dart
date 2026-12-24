// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_config_artifact_config_google_artifact_analysis.dart';
import 'insights_config_artifact_config_google_artifact_registry.dart';

class const InsightsConfigArtifactConfig({
  /// Google Artifact Analysis configurations.
  /// Structure is documented below.
  final pulumi.Input<InsightsConfigArtifactConfigGoogleArtifactAnalysis?>?
  googleArtifactAnalysis,

  /// Google Artifact Registry configurations.
  /// Structure is documented below.
  final pulumi.Input<InsightsConfigArtifactConfigGoogleArtifactRegistry?>?
  googleArtifactRegistry,

  /// The URI of the artifact that is deployed.
  /// e.g. `us-docker.pkg.dev/my-project/my-repo/image`.
  /// The URI does not include the tag / digest because it captures a lineage of
  /// artifacts.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'googleArtifactAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsConfigArtifactConfigGoogleArtifactAnalysis,
            Map<String, dynamic>
          >(googleArtifactAnalysis, (value) => value.toMap()),
      'googleArtifactRegistry':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsConfigArtifactConfigGoogleArtifactRegistry,
            Map<String, dynamic>
          >(googleArtifactRegistry, (value) => value.toMap()),
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleArtifactAnalysis: pulumi.decodeOptionalObjectInput(
        map['googleArtifactAnalysis'],
        InsightsConfigArtifactConfigGoogleArtifactAnalysis.fromMap,
      ),
      googleArtifactRegistry: pulumi.decodeOptionalObjectInput(
        map['googleArtifactRegistry'],
        InsightsConfigArtifactConfigGoogleArtifactRegistry.fromMap,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
