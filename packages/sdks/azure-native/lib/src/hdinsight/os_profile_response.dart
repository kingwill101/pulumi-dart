// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_operating_system_profile_response.dart';

/// The Linux operation systems profile.
class const OsProfileResponse({
  /// The Linux OS profile.
  final pulumi.Input<LinuxOperatingSystemProfileResponse?>?
  linuxOperatingSystemProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linuxOperatingSystemProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxOperatingSystemProfileResponse,
            Map<String, dynamic>
          >(linuxOperatingSystemProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linuxOperatingSystemProfile: pulumi.decodeOptionalObjectInput(
        map['linuxOperatingSystemProfile'],
        LinuxOperatingSystemProfileResponse.fromMap,
      ),
    );
  }
}
