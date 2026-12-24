// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeAgentRuntimeArtifactCodeConfigurationCodeS3({
  /// Name of the Amazon S3 bucket.
  required final pulumi.Input<String> bucket,

  /// Key of the object containing the ZIP file of the source code for the agent runtime in the Amazon S3 bucket.
  required final pulumi.Input<String> prefix,

  /// Version ID of the Amazon S3 object. If not specified, the latest version of the object is used.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'prefix': prefix,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
