// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_test_result_console_log_download_urlargs_doc}
/// Arguments for getTestResultConsoleLogDownloadURL.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_test_result_console_log_download_urlargs_doc}
class const GetTestResultConsoleLogDownloadURLArgs({
  /// The log file name corresponding to the download URL.
  required final pulumi.Input<String> logFileName,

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
      'logFileName': logFileName,
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
      'testResultName': testResultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFileName: pulumi.decodeInput(map['logFileName'], pulumi.decodeString),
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
