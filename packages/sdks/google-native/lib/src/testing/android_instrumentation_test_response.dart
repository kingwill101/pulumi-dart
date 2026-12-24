// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_bundle_response.dart';
import 'file_reference_response.dart';
import 'sharding_option_response.dart';

/// A test of an Android application that can control an Android component independently of its normal lifecycle. Android instrumentation tests run an application APK and test APK inside the same process on a virtual or physical AndroidDevice. They also specify a test runner class, such as com.google.GoogleTestRunner, which can vary on the specific instrumentation framework chosen. See for more information on types of Android tests.
class const AndroidInstrumentationTestResponse({
  /// The APK for the application under test.
  required final pulumi.Input<FileReferenceResponse> appApk,

  /// A multi-apk app bundle for the application under test.
  required final pulumi.Input<AppBundleResponse> appBundle,

  /// The java package for the application under test. The default value is determined by examining the application's manifest.
  required final pulumi.Input<String> appPackageId,

  /// The option of whether running each test within its own invocation of instrumentation with Android Test Orchestrator or not. ** Orchestrator is only compatible with AndroidJUnitRunner version 1.1 or higher! ** Orchestrator offers the following benefits: - No shared state - Crashes are isolated - Logs are scoped per test See for more information about Android Test Orchestrator. If not set, the test will be run without the orchestrator.
  required final pulumi.Input<String> orchestratorOption,

  /// The option to run tests in multiple shards in parallel.
  required final pulumi.Input<ShardingOptionResponse> shardingOption,

  /// The APK containing the test code to be executed.
  required final pulumi.Input<FileReferenceResponse> testApk,

  /// The java package for the test to be executed. The default value is determined by examining the application's manifest.
  required final pulumi.Input<String> testPackageId,

  /// The InstrumentationTestRunner class. The default value is determined by examining the application's manifest.
  required final pulumi.Input<String> testRunnerClass,

  /// Each target must be fully qualified with the package name or class name, in one of these formats: - "package package_name" - "class package_name.class_name" - "class package_name.class_name#method_name" If empty, all targets in the module will be run.
  required final pulumi.Input<List<String>> testTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appApk':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(appApk, (value) => value.toMap()),
      'appBundle':
          pulumi.Input.mapInputValue<AppBundleResponse, Map<String, dynamic>>(
            appBundle,
            (value) => value.toMap(),
          ),
      'appPackageId': appPackageId,
      'orchestratorOption': orchestratorOption,
      'shardingOption':
          pulumi.Input.mapInputValue<
            ShardingOptionResponse,
            Map<String, dynamic>
          >(shardingOption, (value) => value.toMap()),
      'testApk':
          pulumi.Input.mapInputValue<
            FileReferenceResponse,
            Map<String, dynamic>
          >(testApk, (value) => value.toMap()),
      'testPackageId': testPackageId,
      'testRunnerClass': testRunnerClass,
      'testTargets': testTargets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appApk: pulumi.decodeObjectInput(
        map['appApk'],
        FileReferenceResponse.fromMap,
      ),
      appBundle: pulumi.decodeObjectInput(
        map['appBundle'],
        AppBundleResponse.fromMap,
      ),
      appPackageId: pulumi.decodeInput(
        map['appPackageId'],
        pulumi.decodeString,
      ),
      orchestratorOption: pulumi.decodeInput(
        map['orchestratorOption'],
        pulumi.decodeString,
      ),
      shardingOption: pulumi.decodeObjectInput(
        map['shardingOption'],
        ShardingOptionResponse.fromMap,
      ),
      testApk: pulumi.decodeObjectInput(
        map['testApk'],
        FileReferenceResponse.fromMap,
      ),
      testPackageId: pulumi.decodeInput(
        map['testPackageId'],
        pulumi.decodeString,
      ),
      testRunnerClass: pulumi.decodeInput(
        map['testRunnerClass'],
        pulumi.decodeString,
      ),
      testTargets: pulumi.decodeInput(
        map['testTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
