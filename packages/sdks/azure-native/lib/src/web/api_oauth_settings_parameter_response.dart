// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// OAuth settings for the API
class const ApiOAuthSettingsParameterResponse({
  /// Options available to this parameter
  final pulumi.Input<dynamic>? options,

  /// UI definitions per culture as caller can specify the culture
  final pulumi.Input<dynamic>? uiDefinition,

  /// Value of the setting
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'options': ?options,
      'uiDefinition': ?uiDefinition,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      options: pulumi.decodeOptionalInput(map['options'], (value) => value),
      uiDefinition: pulumi.decodeOptionalInput(
        map['uiDefinition'],
        (value) => value,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
