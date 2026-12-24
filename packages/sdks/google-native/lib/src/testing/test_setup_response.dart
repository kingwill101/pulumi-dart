// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_response.dart';
import 'apk_response.dart';
import 'device_file_response.dart';
import 'environment_variable_response.dart';
import 'systrace_setup_response.dart';

/// A description of how to set up the Android device prior to running the test.
class const TestSetupResponse({
  /// The device will be logged in on this account for the duration of the test.
  required final pulumi.Input<AccountResponse> account,

  /// APKs to install in addition to those being directly tested. These will be installed after the app under test. Currently capped at 100.
  required final pulumi.Input<List<ApkResponse>> additionalApks,

  /// List of directories on the device to upload to GCS at the end of the test; they must be absolute paths under /sdcard, /storage or /data/local/tmp. Path names are restricted to characters a-z A-Z 0-9 _ - . + and / Note: The paths /sdcard and /data will be made available and treated as implicit path substitutions. E.g. if /sdcard on a particular device does not map to external storage, the system will replace it with the external storage path prefix for that device.
  required final pulumi.Input<List<String>> directoriesToPull,

  /// Whether to prevent all runtime permissions to be granted at app install
  required final pulumi.Input<bool> dontAutograntPermissions,

  /// Environment variables to set for the test (only applicable for instrumentation tests).
  required final pulumi.Input<List<EnvironmentVariableResponse>>
  environmentVariables,

  /// List of files to push to the device before starting the test.
  required final pulumi.Input<List<DeviceFileResponse>> filesToPush,

  /// Optional. Initial setup APKs to install before the app under test is installed. Currently capped at 100.
  required final pulumi.Input<List<ApkResponse>> initialSetupApks,

  /// The network traffic profile used for running the test. Available network profiles can be queried by using the NETWORK_CONFIGURATION environment type when calling TestEnvironmentDiscoveryService.GetTestEnvironmentCatalog.
  required final pulumi.Input<String> networkProfile,

  /// Systrace configuration for the run. Deprecated: Systrace used Python 2 which was sunsetted on 2020-01-01. Systrace is no longer supported in the Cloud Testing API, and no Systrace file will be provided in the results.
  required final pulumi.Input<SystraceSetupResponse> systrace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account':
          pulumi.Input.mapInputValue<AccountResponse, Map<String, dynamic>>(
            account,
            (value) => value.toMap(),
          ),
      'additionalApks':
          pulumi.Input.mapInputValue<
            List<ApkResponse>,
            List<Map<String, dynamic>>
          >(
            additionalApks,
            (value) =>
                pulumi.Input.encodeList<ApkResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'directoriesToPull': directoriesToPull,
      'dontAutograntPermissions': dontAutograntPermissions,
      'environmentVariables':
          pulumi.Input.mapInputValue<
            List<EnvironmentVariableResponse>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filesToPush':
          pulumi.Input.mapInputValue<
            List<DeviceFileResponse>,
            List<Map<String, dynamic>>
          >(
            filesToPush,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initialSetupApks':
          pulumi.Input.mapInputValue<
            List<ApkResponse>,
            List<Map<String, dynamic>>
          >(
            initialSetupApks,
            (value) =>
                pulumi.Input.encodeList<ApkResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'networkProfile': networkProfile,
      'systrace':
          pulumi.Input.mapInputValue<
            SystraceSetupResponse,
            Map<String, dynamic>
          >(systrace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeObjectInput(
        map['account'],
        AccountResponse.fromMap,
      ),
      additionalApks: pulumi.decodeInput(
        map['additionalApks'],
        (value) => pulumi.decodeObjectList(value, ApkResponse.fromMap),
      ),
      directoriesToPull: pulumi.decodeInput(
        map['directoriesToPull'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dontAutograntPermissions: pulumi.decodeInput(
        map['dontAutograntPermissions'],
        pulumi.decodeBool,
      ),
      environmentVariables: pulumi.decodeInput(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVariableResponse.fromMap),
      ),
      filesToPush: pulumi.decodeInput(
        map['filesToPush'],
        (value) => pulumi.decodeObjectList(value, DeviceFileResponse.fromMap),
      ),
      initialSetupApks: pulumi.decodeInput(
        map['initialSetupApks'],
        (value) => pulumi.decodeObjectList(value, ApkResponse.fromMap),
      ),
      networkProfile: pulumi.decodeInput(
        map['networkProfile'],
        pulumi.decodeString,
      ),
      systrace: pulumi.decodeObjectInput(
        map['systrace'],
        SystraceSetupResponse.fromMap,
      ),
    );
  }
}
