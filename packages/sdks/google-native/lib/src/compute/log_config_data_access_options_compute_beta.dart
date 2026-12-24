// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_data_access_options_log_mode_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigDataAccessOptionsComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigDataAccessOptionsLogModeComputeBeta?>? logMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logMode':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigDataAccessOptionsLogModeComputeBeta,
            String
          >(logMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logMode: pulumi.decodeEnumOptionalInput(
        map['logMode'],
        LogConfigDataAccessOptionsLogModeComputeBeta.fromValue,
      ),
    );
  }
}
