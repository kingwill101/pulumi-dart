// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineOsProfileWindowsConfigAdditionalUnattendConfig({
  /// Specifies the name of the component to configure with the added content. The only allowable value is `Microsoft-Windows-Shell-Setup`.
  required final pulumi.Input<String> component,

  /// Specifies the base-64 encoded XML formatted content that is added to the unattend.xml file for the specified path and component.
  required final pulumi.Input<String> content,

  /// Specifies the name of the pass that the content applies to. The only allowable value is `oobeSystem`.
  required final pulumi.Input<String> pass,

  /// Specifies the name of the setting to which the content applies. Possible values are: `FirstLogonCommands` and `AutoLogon`.
  required final pulumi.Input<String> settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'component': component,
      'content': content,
      'pass': pass,
      'settingName': settingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeInput(map['component'], pulumi.decodeString),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      pass: pulumi.decodeInput(map['pass'], pulumi.decodeString),
      settingName: pulumi.decodeInput(map['settingName'], pulumi.decodeString),
    );
  }
}
