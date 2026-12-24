// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformCustomModelsCustomModelSourceRef({
  /// Access type for the source repository (e.g. ACCESS_TYPE_PUBLIC).
  required final pulumi.Input<String> accessType,

  /// Spaces bucket name for SPACES_BUCKET sources.
  required final pulumi.Input<String> bucket,

  /// Commit SHA pinned for the import.
  required final pulumi.Input<String> commitSha,

  /// Key prefix inside the source bucket.
  required final pulumi.Input<String> prefix,

  /// Region of the source bucket.
  required final pulumi.Input<String> region,

  /// Repository identifier (e.g. HuggingFace repo).
  required final pulumi.Input<String> repoId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': accessType,
      'bucket': bucket,
      'commitSha': commitSha,
      'prefix': prefix,
      'region': region,
      'repoId': repoId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeInput(map['accessType'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      commitSha: pulumi.decodeInput(map['commitSha'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      repoId: pulumi.decodeInput(map['repoId'], pulumi.decodeString),
    );
  }
}
