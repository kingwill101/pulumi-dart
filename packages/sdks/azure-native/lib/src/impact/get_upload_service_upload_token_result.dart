// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUploadServiceUploadToken.
class const GetUploadServiceUploadTokenResult({
  /// The SAS token URL for uploading
  final String? uploadUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uploadUrl': ?uploadUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uploadUrl: pulumi.decodeOptional(map['uploadUrl'], pulumi.decodeString),
    );
  }
}
