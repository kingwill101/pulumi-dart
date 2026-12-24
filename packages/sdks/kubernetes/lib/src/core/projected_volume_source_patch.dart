// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_projection_patch.dart';

/// Represents a projected volume source
class const ProjectedVolumeSourcePatch({
  /// defaultMode are the mode bits used to set permissions on created files by default. Must be an octal value between 0000 and 0777 or a decimal value between 0 and 511. YAML accepts both octal and decimal values, JSON requires decimal values for mode bits. Directories within the path are not affected by this setting. This might be in conflict with other options that affect the file mode, like fsGroup, and the result can be other mode bits set.
  final pulumi.Input<int?>? defaultMode,

  /// defaultUser is Optional: The owner UID of the created files by default. The defaultUser field is only used as a fallback when the item-level user field is unset. (Alpha) This field requires the AtomicWriteVolumeUserFields feature gate to be enabled.
  final pulumi.Input<int?>? defaultUser,

  /// sources is the list of volume projections. Each entry in this list handles one source.
  final pulumi.Input<List<VolumeProjectionPatch>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMode': ?defaultMode,
      'defaultUser': ?defaultUser,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeProjectionPatch>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeProjectionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMode: pulumi.decodeOptionalInput(
        map['defaultMode'],
        pulumi.decodeInt,
      ),
      defaultUser: pulumi.decodeOptionalInput(
        map['defaultUser'],
        pulumi.decodeInt,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeProjectionPatch.fromMap),
      ),
    );
  }
}
