// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_os_profile.dart';

/// Download Request properties
class const DownloadRequest({
  /// Operating system profile.
  required final pulumi.Input<DownloadOsProfile> osProfile,

  /// Target operating system to support polymorphic resource.
  required final pulumi.Input<dynamic> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osProfile':
          pulumi.Input.mapInputValue<DownloadOsProfile, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        DownloadOsProfile.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], (value) => value),
    );
  }
}
