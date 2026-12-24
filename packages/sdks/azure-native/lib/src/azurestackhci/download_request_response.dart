// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_os_profile_response.dart';

/// Download Request properties
class const DownloadRequestResponse({
  /// Operating system profile.
  required final pulumi.Input<DownloadOsProfileResponse> osProfile,

  /// Target operating system to support polymorphic resource.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osProfile':
          pulumi.Input.mapInputValue<
            DownloadOsProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        DownloadOsProfileResponse.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
