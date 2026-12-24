// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTestBaseAccountFileUploadUrl.
class const GetTestBaseAccountFileUploadUrlResult({
  /// The blob path of the uploaded package. It will be used as the 'blobPath' property of PackageResource.
  final String? blobPath,

  /// The URL used for uploading the package.
  final String? uploadUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'blobPath': ?blobPath, 'uploadUrl': ?uploadUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobPath: pulumi.decodeOptional(map['blobPath'], pulumi.decodeString),
      uploadUrl: pulumi.decodeOptional(map['uploadUrl'], pulumi.decodeString),
    );
  }
}
