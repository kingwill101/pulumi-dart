// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_os_profile_linux.dart';
import 'get_os_profile_window.dart';

class const GetOsProfile({
  /// Specifies the host OS name of the Azure Arc machine.
  required final pulumi.Input<String> computerName,

  /// A `linux` block as defined above.
  required final pulumi.Input<List<GetOsProfileLinux>> linuxes,

  /// A `windows` block as defined below.
  required final pulumi.Input<List<GetOsProfileWindow>> windows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computerName': computerName,
      'linuxes':
          pulumi.Input.mapInputValue<
            List<GetOsProfileLinux>,
            List<Map<String, dynamic>>
          >(
            linuxes,
            (value) =>
                pulumi.Input.encodeList<
                  GetOsProfileLinux,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windows':
          pulumi.Input.mapInputValue<
            List<GetOsProfileWindow>,
            List<Map<String, dynamic>>
          >(
            windows,
            (value) =>
                pulumi.Input.encodeList<
                  GetOsProfileWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computerName: pulumi.decodeInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      linuxes: pulumi.decodeInput(
        map['linuxes'],
        (value) => pulumi.decodeObjectList(value, GetOsProfileLinux.fromMap),
      ),
      windows: pulumi.decodeInput(
        map['windows'],
        (value) => pulumi.decodeObjectList(value, GetOsProfileWindow.fromMap),
      ),
    );
  }
}
