// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_patching_status_response.dart';

/// Returns metadata about the operating system image for this compute instance.
class const ImageMetadataResponse({
  /// Specifies the current operating system image version this compute instance is running on.
  final pulumi.Input<String?>? currentImageVersion,

  /// Specifies whether this compute instance is running on the latest operating system image.
  final pulumi.Input<bool?>? isLatestOsImageVersion,

  /// Specifies the latest available operating system image version.
  final pulumi.Input<String?>? latestImageVersion,

  /// Metadata about the os patching.
  required final pulumi.Input<OsPatchingStatusResponse> osPatchingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentImageVersion': ?currentImageVersion,
      'isLatestOsImageVersion': ?isLatestOsImageVersion,
      'latestImageVersion': ?latestImageVersion,
      'osPatchingStatus':
          pulumi.Input.mapInputValue<
            OsPatchingStatusResponse,
            Map<String, dynamic>
          >(osPatchingStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentImageVersion: pulumi.decodeOptionalInput(
        map['currentImageVersion'],
        pulumi.decodeString,
      ),
      isLatestOsImageVersion: pulumi.decodeOptionalInput(
        map['isLatestOsImageVersion'],
        pulumi.decodeBool,
      ),
      latestImageVersion: pulumi.decodeOptionalInput(
        map['latestImageVersion'],
        pulumi.decodeString,
      ),
      osPatchingStatus: pulumi.decodeObjectInput(
        map['osPatchingStatus'],
        OsPatchingStatusResponse.fromMap,
      ),
    );
  }
}
