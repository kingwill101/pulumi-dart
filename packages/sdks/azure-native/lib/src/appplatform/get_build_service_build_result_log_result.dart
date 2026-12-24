// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBuildServiceBuildResultLog.
class const GetBuildServiceBuildResultLogResult({
  /// The public download URL of this build result log
  final String? blobUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'blobUrl': ?blobUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUrl: pulumi.decodeOptional(map['blobUrl'], pulumi.decodeString),
    );
  }
}
