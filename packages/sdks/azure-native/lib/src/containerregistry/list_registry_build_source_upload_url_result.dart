// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listRegistryBuildSourceUploadUrl.
class const ListRegistryBuildSourceUploadUrlResult({
  /// The relative path to the source. This is used to submit the subsequent queue build request.
  final String? relativePath,

  /// The URL where the client can upload the source.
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
