// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSourceConfigurationCodeRepositorySourceCodeVersion({
  /// Type of version identifier. For a git-based repository, branches represent versions. Valid values: `BRANCH`.
  required final pulumi.Input<String> type,

  /// Source code version. For a git-based repository, a branch name maps to a specific version. App Runner uses the most recent commit to the branch.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
