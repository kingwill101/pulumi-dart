// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_reference.dart';
import 'ios_device_file.dart';

/// A description of how to set up an iOS device prior to running the test.
class const IosTestSetup({
  /// iOS apps to install in addition to those being directly tested.
  final pulumi.Input<List<FileReference>?>? additionalIpas,

  /// The network traffic profile used for running the test. Available network profiles can be queried by using the NETWORK_CONFIGURATION environment type when calling TestEnvironmentDiscoveryService.GetTestEnvironmentCatalog.
  final pulumi.Input<String?>? networkProfile,

  /// List of directories on the device to upload to Cloud Storage at the end of the test. Directories should either be in a shared directory (such as /private/var/mobile/Media) or within an accessible directory inside the app's filesystem (such as /Documents) by specifying the bundle ID.
  final pulumi.Input<List<IosDeviceFile>?>? pullDirectories,

  /// List of files to push to the device before starting the test.
  final pulumi.Input<List<IosDeviceFile>?>? pushFiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalIpas':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileReference>,
            List<Map<String, dynamic>>
          >(
            additionalIpas,
            (value) =>
                pulumi.Input.encodeList<FileReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'networkProfile': ?networkProfile,
      'pullDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<IosDeviceFile>,
            List<Map<String, dynamic>>
          >(
            pullDirectories,
            (value) =>
                pulumi.Input.encodeList<IosDeviceFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'pushFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<IosDeviceFile>,
            List<Map<String, dynamic>>
          >(
            pushFiles,
            (value) =>
                pulumi.Input.encodeList<IosDeviceFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalIpas: pulumi.decodeOptionalInput(
        map['additionalIpas'],
        (value) => pulumi.decodeObjectList(value, FileReference.fromMap),
      ),
      networkProfile: pulumi.decodeOptionalInput(
        map['networkProfile'],
        pulumi.decodeString,
      ),
      pullDirectories: pulumi.decodeOptionalInput(
        map['pullDirectories'],
        (value) => pulumi.decodeObjectList(value, IosDeviceFile.fromMap),
      ),
      pushFiles: pulumi.decodeOptionalInput(
        map['pushFiles'],
        (value) => pulumi.decodeObjectList(value, IosDeviceFile.fromMap),
      ),
    );
  }
}
