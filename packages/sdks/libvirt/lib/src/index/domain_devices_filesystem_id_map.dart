// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_filesystem_id_map_gid.dart';
import 'domain_devices_filesystem_id_map_uid.dart';

class const DomainDevicesFilesystemIdMap({
  /// Configures group ID mapping for the filesystem.
  final pulumi.Input<List<DomainDevicesFilesystemIdMapGid>?>? gids,

  /// Configures user ID mapping for the filesystem.
  final pulumi.Input<List<DomainDevicesFilesystemIdMapUid>?>? uids,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gids':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesFilesystemIdMapGid>,
            List<Map<String, dynamic>>
          >(
            gids,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesFilesystemIdMapGid,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uids':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesFilesystemIdMapUid>,
            List<Map<String, dynamic>>
          >(
            uids,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesFilesystemIdMapUid,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gids: pulumi.decodeOptionalInput(
        map['gids'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesFilesystemIdMapGid.fromMap,
        ),
      ),
      uids: pulumi.decodeOptionalInput(
        map['uids'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesFilesystemIdMapUid.fromMap,
        ),
      ),
    );
  }
}
