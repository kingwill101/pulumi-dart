// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppSiteConfigAutoHealSettingActionCustomAction({
  /// The command run when this `autoHeal` action is triggered.
  required final pulumi.Input<String> executable,

  /// The parameters passed to the `executable`.
  required final pulumi.Input<String> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executable': executable,
      'parameters': parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executable: pulumi.decodeInput(map['executable'], pulumi.decodeString),
      parameters: pulumi.decodeInput(map['parameters'], pulumi.decodeString),
    );
  }
}
