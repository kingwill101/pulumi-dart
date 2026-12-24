// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotSiteConfigAutoHealSettingActionCustomAction({
  /// The executable to run for the `customAction`.
  required final pulumi.Input<String> executable,

  /// The parameters to pass to the specified `executable`.
  final pulumi.Input<String?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executable': executable,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executable: pulumi.decodeInput(map['executable'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
    );
  }
}
