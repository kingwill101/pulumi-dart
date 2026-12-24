// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_test_base_account_file_upload_url_args_doc}
/// Arguments for getTestBaseAccountFileUploadUrl.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_test_base_account_file_upload_url_args_doc}
class const GetTestBaseAccountFileUploadUrlArgs({
  /// The custom file name of the uploaded blob.
  final pulumi.Input<String?>? blobName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource type for file uploading.
  final pulumi.Input<dynamic>? resourceType,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobName': ?blobName,
      'resourceGroupName': resourceGroupName,
      'resourceType': ?resourceType,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobName: pulumi.decodeOptionalInput(
        map['blobName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        (value) => value,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
