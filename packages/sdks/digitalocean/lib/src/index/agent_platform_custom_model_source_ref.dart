// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPlatformCustomModelSourceRef({
  /// Access type for the source repository. One of ACCESS_TYPE_PUBLIC, ACCESS_TYPE_PRIVATE, ACCESS_TYPE_GATED.
  final pulumi.Input<String?>? accessType,

  /// Spaces bucket name for SOURCE_TYPE_SPACES_BUCKET sources.
  final pulumi.Input<String?>? bucket,

  /// Commit SHA to pin for the import. If omitted, the API resolves and returns the SHA actually imported.
  final pulumi.Input<String?>? commitSha,

  /// HuggingFace token used to access ACCESS_TYPE_PRIVATE or ACCESS_TYPE_GATED repositories. The API never returns it, but it is stored in state; use hfTokenWo to avoid that.
  final pulumi.Input<String?>? hfToken,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// HuggingFace token used to access ACCESS_TYPE_PRIVATE or ACCESS_TYPE_GATED repositories, as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? hfTokenWo,

  /// Key prefix inside the source bucket.
  final pulumi.Input<String?>? prefix,

  /// Region of the source bucket.
  final pulumi.Input<String?>? region,

  /// Repository identifier (e.g. the HuggingFace repo). Required for SOURCE_TYPE_HUGGINGFACE sources.
  final pulumi.Input<String?>? repoId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'bucket': ?bucket,
      'commitSha': ?commitSha,
      'hfToken': ?hfToken,
      'hfTokenWo': ?hfTokenWo,
      'prefix': ?prefix,
      'region': ?region,
      'repoId': ?repoId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      commitSha: pulumi.decodeOptionalInput(
        map['commitSha'],
        pulumi.decodeString,
      ),
      hfToken: pulumi.decodeOptionalInput(map['hfToken'], pulumi.decodeString),
      hfTokenWo: pulumi.decodeOptionalInput(
        map['hfTokenWo'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repoId: pulumi.decodeOptionalInput(map['repoId'], pulumi.decodeString),
    );
  }
}
