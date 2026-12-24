// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Pipeline template metadata if PipelineJob.template_uri is from supported template registry. Currently, the only supported registry is Artifact Registry.
class const GoogleCloudAiplatformV1beta1PipelineTemplateMetadataResponse({
  /// The version_name in artifact registry. Will always be presented in output if the PipelineJob.template_uri is from supported template registry. Format is "sha256:abcdef123456...".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
