// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_archive_response.dart';
import 'aml_filesystem_hsm_settings_response.dart';

/// Hydration and archive settings and status
class const AmlFilesystemResponseHsm({
  /// Archive status
  required final pulumi.Input<List<AmlFilesystemArchiveResponse>> archiveStatus,

  /// Specifies HSM settings of the AML file system.
  final pulumi.Input<AmlFilesystemHsmSettingsResponse?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveStatus':
          pulumi.Input.mapInputValue<
            List<AmlFilesystemArchiveResponse>,
            List<Map<String, dynamic>>
          >(
            archiveStatus,
            (value) =>
                pulumi.Input.encodeList<
                  AmlFilesystemArchiveResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemHsmSettingsResponse,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveStatus: pulumi.decodeInput(
        map['archiveStatus'],
        (value) => pulumi.decodeObjectList(
          value,
          AmlFilesystemArchiveResponse.fromMap,
        ),
      ),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        AmlFilesystemHsmSettingsResponse.fromMap,
      ),
    );
  }
}
