// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies additional XML formatted information that can be included in the Unattend.xml file, which is used by Windows Setup. Contents are defined by setting name, component name, and the pass in which the content is applied.
class const AdditionalUnattendContentResponse({
  /// The component name. Currently, the only allowable value is Microsoft-Windows-Shell-Setup.
  final pulumi.Input<String?>? componentName,

  /// Specifies the XML formatted content that is added to the unattend.xml file for the specified path and component. The XML must be less than 4KB and must include the root element for the setting or feature that is being inserted.
  final pulumi.Input<String?>? content,

  /// The pass name. Currently, the only allowable value is OobeSystem.
  final pulumi.Input<String?>? passName,

  /// Specifies the name of the setting to which the content applies. Possible values are: FirstLogonCommands and AutoLogon.
  final pulumi.Input<String?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': ?componentName,
      'content': ?content,
      'passName': ?passName,
      'settingName': ?settingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeOptionalInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      passName: pulumi.decodeOptionalInput(
        map['passName'],
        pulumi.decodeString,
      ),
      settingName: pulumi.decodeOptionalInput(
        map['settingName'],
        pulumi.decodeString,
      ),
    );
  }
}
