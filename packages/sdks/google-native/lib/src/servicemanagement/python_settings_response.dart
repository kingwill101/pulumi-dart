// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'common_language_settings_response.dart';

/// Settings for Python client libraries.
class const PythonSettingsResponse({
  /// Some settings.
  required final pulumi.Input<CommonLanguageSettingsResponse> common,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'common':
          pulumi.Input.mapInputValue<
            CommonLanguageSettingsResponse,
            Map<String, dynamic>
          >(common, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      common: pulumi.decodeObjectInput(
        map['common'],
        CommonLanguageSettingsResponse.fromMap,
      ),
    );
  }
}
