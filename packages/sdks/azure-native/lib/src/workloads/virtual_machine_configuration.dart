// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_reference.dart';
import 'osprofile.dart';

/// Defines the virtual machine configuration.
class const VirtualMachineConfiguration({
  /// The image reference.
  required final pulumi.Input<ImageReference> imageReference,

  /// The OS profile.
  required final pulumi.Input<OSProfile> osProfile,

  /// The virtual machine size.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageReference':
          pulumi.Input.mapInputValue<ImageReference, Map<String, dynamic>>(
            imageReference,
            (value) => value.toMap(),
          ),
      'osProfile': pulumi.Input.mapInputValue<OSProfile, Map<String, dynamic>>(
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
        ImageReference.fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(map['osProfile'], OSProfile.fromMap),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
