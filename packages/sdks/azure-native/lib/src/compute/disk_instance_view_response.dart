// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_settings_response.dart';
import 'instance_view_status_response.dart';

/// The instance view of the disk.
class const DiskInstanceViewResponse({
  /// Specifies the encryption settings for the OS Disk. &lt;br&gt;&lt;br&gt; Minimum api-version: 2015-06-15
  final pulumi.Input<List<DiskEncryptionSettingsResponse>?>? encryptionSettings,

  /// The disk name.
  final pulumi.Input<String?>? name,

  /// The resource status information.
  final pulumi.Input<List<InstanceViewStatusResponse>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskEncryptionSettingsResponse>,
            List<Map<String, dynamic>>
          >(
            encryptionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  DiskEncryptionSettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceViewStatusResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceViewStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSettings: pulumi.decodeOptionalInput(
        map['encryptionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          DiskEncryptionSettingsResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceViewStatusResponse.fromMap),
      ),
    );
  }
}
