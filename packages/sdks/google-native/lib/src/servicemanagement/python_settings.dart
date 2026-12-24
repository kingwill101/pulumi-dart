// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_language_settings.dart';

/// Settings for Python client libraries.
class const PythonSettings({
  /// Some settings.
  final pulumi.Input<CommonLanguageSettings?>? common,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'common':
          ?pulumi.Input.mapOptionalInputValue<
            CommonLanguageSettings,
            Map<String, dynamic>
          >(common, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      common: pulumi.decodeOptionalObjectInput(
        map['common'],
        CommonLanguageSettings.fromMap,
      ),
    );
  }
}
