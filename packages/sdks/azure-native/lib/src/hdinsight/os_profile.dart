// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_operating_system_profile.dart';

/// The Linux operation systems profile.
class const OsProfile({
  /// The Linux OS profile.
  final pulumi.Input<LinuxOperatingSystemProfile?>? linuxOperatingSystemProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxOperatingSystemProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxOperatingSystemProfile,
            Map<String, dynamic>
          >(linuxOperatingSystemProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxOperatingSystemProfile: pulumi.decodeOptionalObjectInput(
        map['linuxOperatingSystemProfile'],
        LinuxOperatingSystemProfile.fromMap,
      ),
    );
  }
}
