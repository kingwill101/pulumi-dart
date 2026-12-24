// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetOsProfileWindowsConfigurationAdditionalUnattendContent({
  /// The XML formatted content that is added to the unattend.xml file for the specified path and component. Changing this forces a new resource to be created.
  required final pulumi.Input<String> content,

  /// The name of the setting to which the content applies. Possible values are `AutoLogon` and `FirstLogonCommands`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> setting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'setting': setting};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      setting: pulumi.decodeInput(map['setting'], pulumi.decodeString),
    );
  }
}
