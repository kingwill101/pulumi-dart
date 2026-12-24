// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference_response.dart';
import 'ios_device_file_response.dart';

/// A description of how to set up an iOS device prior to running the test.
class const IosTestSetupResponse({
  /// iOS apps to install in addition to those being directly tested.
  required final pulumi.Input<List<FileReferenceResponse>> additionalIpas,

  /// The network traffic profile used for running the test. Available network profiles can be queried by using the NETWORK_CONFIGURATION environment type when calling TestEnvironmentDiscoveryService.GetTestEnvironmentCatalog.
  required final pulumi.Input<String> networkProfile,

  /// List of directories on the device to upload to Cloud Storage at the end of the test. Directories should either be in a shared directory (such as /private/var/mobile/Media) or within an accessible directory inside the app's filesystem (such as /Documents) by specifying the bundle ID.
  required final pulumi.Input<List<IosDeviceFileResponse>> pullDirectories,

  /// List of files to push to the device before starting the test.
  required final pulumi.Input<List<IosDeviceFileResponse>> pushFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalIpas':
          pulumi.Input.mapInputValue<
            List<FileReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            additionalIpas,
            (value) =>
                pulumi.Input.encodeList<
                  FileReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkProfile': networkProfile,
      'pullDirectories':
          pulumi.Input.mapInputValue<
            List<IosDeviceFileResponse>,
            List<Map<String, dynamic>>
          >(
            pullDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  IosDeviceFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushFiles':
          pulumi.Input.mapInputValue<
            List<IosDeviceFileResponse>,
            List<Map<String, dynamic>>
          >(
            pushFiles,
            (value) =>
                pulumi.Input.encodeList<
                  IosDeviceFileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalIpas: pulumi.decodeInput(
        map['additionalIpas'],
        (value) =>
            pulumi.decodeObjectList(value, FileReferenceResponse.fromMap),
      ),
      networkProfile: pulumi.decodeInput(
        map['networkProfile'],
        pulumi.decodeString,
      ),
      pullDirectories: pulumi.decodeInput(
        map['pullDirectories'],
        (value) =>
            pulumi.decodeObjectList(value, IosDeviceFileResponse.fromMap),
      ),
      pushFiles: pulumi.decodeInput(
        map['pushFiles'],
        (value) =>
            pulumi.decodeObjectList(value, IosDeviceFileResponse.fromMap),
      ),
    );
  }
}
