// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'component_name.dart';
import 'pass_name.dart';
import 'setting_names.dart';

/// Specifies additional XML formatted information that can be included in the Unattend.xml file, which is used by Windows Setup. Contents are defined by setting name, component name, and the pass in which the content is applied.
class const AdditionalUnattendContent({
  /// The component name. Currently, the only allowable value is Microsoft-Windows-Shell-Setup.
  final pulumi.Input<ComponentName?>? componentName,

  /// Specifies the XML formatted content that is added to the unattend.xml file for the specified path and component. The XML must be less than 4KB and must include the root element for the setting or feature that is being inserted.
  final pulumi.Input<String?>? content,

  /// The pass name. Currently, the only allowable value is OobeSystem.
  final pulumi.Input<PassName?>? passName,

  /// Specifies the name of the setting to which the content applies. Possible values are: FirstLogonCommands and AutoLogon.
  final pulumi.Input<SettingNames?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName':
          ?pulumi.Input.mapOptionalInputValue<ComponentName, String>(
            componentName,
            (value) => value.wireValue,
          ),
      'content': ?content,
      'passName': ?pulumi.Input.mapOptionalInputValue<PassName, String>(
        passName,
        (value) => value.wireValue,
      ),
      'settingName': ?pulumi.Input.mapOptionalInputValue<SettingNames, String>(
        settingName,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeEnumOptionalInput(
        map['componentName'],
        ComponentName.fromValue,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      passName: pulumi.decodeEnumOptionalInput(
        map['passName'],
        PassName.fromValue,
      ),
      settingName: pulumi.decodeEnumOptionalInput(
        map['settingName'],
        SettingNames.fromValue,
      ),
    );
  }
}
