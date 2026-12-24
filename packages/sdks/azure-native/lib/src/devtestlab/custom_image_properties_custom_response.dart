// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for creating a custom image from a VHD.
class const CustomImagePropertiesCustomResponse({
  /// The image name.
  final pulumi.Input<String?>? imageName,

  /// The OS type of the custom image (i.e. Windows, Linux)
  required final pulumi.Input<String> osType,

  /// Indicates whether sysprep has been run on the VHD.
  final pulumi.Input<bool?>? sysPrep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': ?imageName,
      'osType': osType,
      'sysPrep': ?sysPrep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      sysPrep: pulumi.decodeOptionalInput(map['sysPrep'], pulumi.decodeBool),
    );
  }
}
