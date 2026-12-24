// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotObfuscationSetting({
  /// Whether Amazon Lex obscures slot values in conversation logs. Valid values are `DefaultObfuscation` and `None`.
  required final pulumi.Input<String> obfuscationSettingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'obfuscationSettingType': obfuscationSettingType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      obfuscationSettingType: pulumi.decodeInput(
        map['obfuscationSettingType'],
        pulumi.decodeString,
      ),
    );
  }
}
