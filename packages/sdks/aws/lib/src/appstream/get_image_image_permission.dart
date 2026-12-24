// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageImagePermission({
  /// Whether the image can be used for a fleet.
  required final pulumi.Input<bool> allowFleet,

  /// Whether the image can be used for an image builder.
  required final pulumi.Input<bool> allowImageBuilder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowFleet': allowFleet,
      'allowImageBuilder': allowImageBuilder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowFleet: pulumi.decodeInput(map['allowFleet'], pulumi.decodeBool),
      allowImageBuilder: pulumi.decodeInput(
        map['allowImageBuilder'],
        pulumi.decodeBool,
      ),
    );
  }
}
