// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpaceSpaceSharingSettings({
  /// Specifies the sharing type of the space. Valid values are `Private` and `Shared`.
  required final pulumi.Input<String> sharingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sharingType': sharingType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sharingType: pulumi.decodeInput(map['sharingType'], pulumi.decodeString),
    );
  }
}
