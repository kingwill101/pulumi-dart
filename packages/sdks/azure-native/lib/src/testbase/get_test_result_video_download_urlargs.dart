// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_test_result_video_download_urlargs_doc}
/// Arguments for getTestResultVideoDownloadURL.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_test_result_video_download_urlargs_doc}
class const GetTestResultVideoDownloadURLArgs({
  /// The resource name of the Test Base Package.
  required final pulumi.Input<String> packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,

  /// The Test Result Name. It equals to TestResult-{TestResultId} string.
  required final pulumi.Input<String> testResultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
      'testResultName': testResultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
      testResultName: pulumi.decodeInput(
        map['testResultName'],
        pulumi.decodeString,
      ),
    );
  }
}
