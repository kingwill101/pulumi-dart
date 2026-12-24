// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies additional XML formatted information that can be included in the
/// Unattend.xml file, which is used by Windows Setup. Contents are defined by
/// setting name, component name, and the pass in which the content is applied.
class const AdditionalUnattendContentResponse({
  /// The component name. Currently, the only allowable value is
  /// Microsoft-Windows-Shell-Setup.
  final pulumi.Input<String?>? componentName,

  /// The pass name. Currently, the only allowable value is OobeSystem.
  final pulumi.Input<String?>? passName,

  /// Specifies the name of the setting to which the content applies. Possible values
  /// are: FirstLogonCommands and AutoLogon.
  final pulumi.Input<String?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': ?componentName,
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
