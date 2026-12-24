// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebhookFilterGroupFilter({
  /// If set to `true`, the specified filter does *not* trigger a build. Defaults to `false`.
  final pulumi.Input<bool?>? excludeMatchedPattern,

  /// For a filter that uses `EVENT` type, a comma-separated string that specifies one event: `PUSH`, `PULL_REQUEST_CREATED`, `PULL_REQUEST_UPDATED`, `PULL_REQUEST_REOPENED`. `PULL_REQUEST_MERGED`, `WORKFLOW_JOB_QUEUED` works with GitHub & GitHub Enterprise only. For a filter that uses any of the other filter types, a regular expression.
  required final pulumi.Input<String> pattern,

  /// Webhook filter group's type. Valid values: `EVENT`, `BASE_REF`, `HEAD_REF`, `ACTOR_ACCOUNT_ID`, `FILE_PATH`, `COMMIT_MESSAGE`, `WORKFLOW_NAME`, `TAG_NAME`, `RELEASE_NAME`, `REPOSITORY_NAME`, `ORGANIZATION_NAME`. At least one filter group must specify `EVENT` as its type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeMatchedPattern': ?excludeMatchedPattern,
      'pattern': pattern,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeMatchedPattern: pulumi.decodeOptionalInput(
        map['excludeMatchedPattern'],
        pulumi.decodeBool,
      ),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
