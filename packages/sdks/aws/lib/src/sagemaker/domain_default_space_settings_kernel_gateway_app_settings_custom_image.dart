// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsKernelGatewayAppSettingsCustomImage({
  /// The name of the App Image Config.
  required final pulumi.Input<String> appImageConfigName,

  /// The name of the Custom Image.
  required final pulumi.Input<String> imageName,

  /// The version number of the Custom Image.
  final pulumi.Input<int?>? imageVersionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appImageConfigName': appImageConfigName,
      'imageName': imageName,
      'imageVersionNumber': ?imageVersionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appImageConfigName: pulumi.decodeInput(
        map['appImageConfigName'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageVersionNumber: pulumi.decodeOptionalInput(
        map['imageVersionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
