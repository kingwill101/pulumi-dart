// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference_response.dart';
import 'osprofile_response.dart';

/// Defines the virtual machine configuration.
class const VirtualMachineConfigurationResponse({
  /// The image reference.
  required final pulumi.Input<ImageReferenceResponse> imageReference,

  /// The OS profile.
  required final pulumi.Input<OSProfileResponse> osProfile,

  /// The virtual machine size.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageReference':
          pulumi.Input.mapInputValue<
            ImageReferenceResponse,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<OSProfileResponse, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'vmSize': vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageReference: pulumi.decodeObjectInput(
        map['imageReference'],
        ImageReferenceResponse.fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
