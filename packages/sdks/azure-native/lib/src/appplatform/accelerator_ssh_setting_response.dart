// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth setting for SSH auth.
class const AcceleratorSshSettingResponse({
  /// The type of the auth setting.
  /// Expected value is 'SSH'.
  required final pulumi.Input<String> authType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authType': authType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
    );
  }
}
