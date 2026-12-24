// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_install_patches_linux.dart';
import 'configuration_install_patches_window.dart';

class const ConfigurationInstallPatches({
  /// A `linux` block as defined above. This property only applies when `scope` is set to `InGuestPatch`
  final pulumi.Input<List<ConfigurationInstallPatchesLinux>?>? linuxes,

  /// Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed. Possible values are `Always`, `IfRequired` and `Never`. This property only applies when `scope` is set to `InGuestPatch`.
  final pulumi.Input<String?>? reboot,

  /// A `windows` block as defined above. This property only applies when `scope` is set to `InGuestPatch`
  final pulumi.Input<List<ConfigurationInstallPatchesWindow>?>? windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationInstallPatchesLinux>,
            List<Map<String, dynamic>>
          >(
            linuxes,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationInstallPatchesLinux,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reboot': ?reboot,
      'windows':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationInstallPatchesWindow>,
            List<Map<String, dynamic>>
          >(
            windows,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationInstallPatchesWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxes: pulumi.decodeOptionalInput(
        map['linuxes'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationInstallPatchesLinux.fromMap,
        ),
      ),
      reboot: pulumi.decodeOptionalInput(map['reboot'], pulumi.decodeString),
      windows: pulumi.decodeOptionalInput(
        map['windows'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationInstallPatchesWindow.fromMap,
        ),
      ),
    );
  }
}
