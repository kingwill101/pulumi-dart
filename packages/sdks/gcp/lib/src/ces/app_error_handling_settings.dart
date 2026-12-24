// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_error_handling_settings_end_session_config.dart';
import 'app_error_handling_settings_fallback_response_config.dart';

class const AppErrorHandlingSettings({
  /// Configuration for ending the session in case of system errors (e.g. LLM
  /// errors).
  /// Structure is documented below.
  final pulumi.Input<AppErrorHandlingSettingsEndSessionConfig?>?
  endSessionConfig,

  /// The strategy to use for error handling.
  /// Possible values:
  /// NONE
  /// FALLBACK_RESPONSE
  /// END_SESSION
  final pulumi.Input<String?>? errorHandlingStrategy,

  /// Configuration for handling fallback responses.
  /// Structure is documented below.
  final pulumi.Input<AppErrorHandlingSettingsFallbackResponseConfig?>?
  fallbackResponseConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endSessionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppErrorHandlingSettingsEndSessionConfig,
            Map<String, dynamic>
          >(endSessionConfig, (value) => value.toMap()),
      'errorHandlingStrategy': ?errorHandlingStrategy,
      'fallbackResponseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AppErrorHandlingSettingsFallbackResponseConfig,
            Map<String, dynamic>
          >(fallbackResponseConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endSessionConfig: pulumi.decodeOptionalObjectInput(
        map['endSessionConfig'],
        AppErrorHandlingSettingsEndSessionConfig.fromMap,
      ),
      errorHandlingStrategy: pulumi.decodeOptionalInput(
        map['errorHandlingStrategy'],
        pulumi.decodeString,
      ),
      fallbackResponseConfig: pulumi.decodeOptionalObjectInput(
        map['fallbackResponseConfig'],
        AppErrorHandlingSettingsFallbackResponseConfig.fromMap,
      ),
    );
  }
}
