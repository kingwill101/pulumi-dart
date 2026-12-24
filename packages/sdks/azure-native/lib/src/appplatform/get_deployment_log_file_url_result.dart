// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDeploymentLogFileUrl.
class const GetDeploymentLogFileUrlResult({
  /// URL of the log file
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeOptional(map['url'], pulumi.decodeString));
  }
}
