// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOnlineDeploymentLogs.
class const GetOnlineDeploymentLogsResult({
  /// The retrieved online deployment logs.
  final String? content,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
    );
  }
}
