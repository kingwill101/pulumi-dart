// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_install_patch_linux.dart';
import 'get_configuration_install_patch_window.dart';

class const GetConfigurationInstallPatch({
  /// A `linux` block as defined below.
  required final pulumi.Input<List<GetConfigurationInstallPatchLinux>> linuxes,

  /// Possible reboot preference as defined by the user based on which it would be decided to reboot the machine or not after the patch operation is completed.
  required final pulumi.Input<String> reboot,

  /// A `windows` block as defined below.
  required final pulumi.Input<List<GetConfigurationInstallPatchWindow>> windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxes':
          pulumi.Input.mapInputValue<
            List<GetConfigurationInstallPatchLinux>,
            List<Map<String, dynamic>>
          >(
            linuxes,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigurationInstallPatchLinux,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reboot': reboot,
      'windows':
          pulumi.Input.mapInputValue<
            List<GetConfigurationInstallPatchWindow>,
            List<Map<String, dynamic>>
          >(
            windows,
            (value) =>
                pulumi.Input.encodeList<
                  GetConfigurationInstallPatchWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxes: pulumi.decodeInput(
        map['linuxes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationInstallPatchLinux.fromMap,
        ),
      ),
      reboot: pulumi.decodeInput(map['reboot'], pulumi.decodeString),
      windows: pulumi.decodeInput(
        map['windows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationInstallPatchWindow.fromMap,
        ),
      ),
    );
  }
}
