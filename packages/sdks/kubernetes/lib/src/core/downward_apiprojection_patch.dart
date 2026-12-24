// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'downward_apivolume_file_patch.dart';

/// Represents downward API info for projecting into a projected volume. Note that this is identical to a downwardAPI volume source without the default mode.
class const DownwardAPIProjectionPatch({
  /// Items is a list of DownwardAPIVolume file
  final pulumi.Input<List<DownwardAPIVolumeFilePatch>?>? items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<DownwardAPIVolumeFilePatch>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  DownwardAPIVolumeFilePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) =>
            pulumi.decodeObjectList(value, DownwardAPIVolumeFilePatch.fromMap),
      ),
    );
  }
}
