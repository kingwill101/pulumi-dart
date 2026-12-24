// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBuildServiceResourceUploadUrl.
class const GetBuildServiceResourceUploadUrlResult({
  /// Source relative path
  final String? relativePath,

  /// Upload URL
  final String? uploadUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'relativePath': ?relativePath,
      'uploadUrl': ?uploadUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      relativePath: pulumi.decodeOptional(
        map['relativePath'],
        pulumi.decodeString,
      ),
      uploadUrl: pulumi.decodeOptional(map['uploadUrl'], pulumi.decodeString),
    );
  }
}
