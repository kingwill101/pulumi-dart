// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_update_settings_classifications_item_osconfig_v1beta.dart';

/// Windows patching is performed using the Windows Update Agent.
class const WindowsUpdateSettingsOsconfigV1beta({
  /// Only apply updates of these windows update classifications. If empty, all updates are applied.
  final pulumi.Input<
    List<WindowsUpdateSettingsClassificationsItemOsconfigV1beta>?
  >?
  classifications,

  /// List of KBs to exclude from update.
  final pulumi.Input<List<String>?>? excludes,

  /// An exclusive list of kbs to be updated. These are the only patches that will be updated. This field must not be used with other patch configurations.
  final pulumi.Input<List<String>?>? exclusivePatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsUpdateSettingsClassificationsItemOsconfigV1beta>,
            List<String>
          >(
            classifications,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsUpdateSettingsClassificationsItemOsconfigV1beta,
                  String
                >(value, (value) => value.wireValue),
          ),
      'excludes': ?excludes,
      'exclusivePatches': ?exclusivePatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classifications: pulumi.decodeOptionalInput(
        map['classifications'],
        (value) => pulumi.decodeEnumList(
          value,
          WindowsUpdateSettingsClassificationsItemOsconfigV1beta.fromValue,
        ),
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusivePatches: pulumi.decodeOptionalInput(
        map['exclusivePatches'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
