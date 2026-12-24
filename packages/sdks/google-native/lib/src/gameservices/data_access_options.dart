// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_access_options_log_mode.dart';

/// Write a Data Access (Gin) log
class const DataAccessOptions({
  final pulumi.Input<DataAccessOptionsLogMode?>? logMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logMode':
          ?pulumi.Input.mapOptionalInputValue<DataAccessOptionsLogMode, String>(
            logMode,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logMode: pulumi.decodeEnumOptionalInput(
        map['logMode'],
        DataAccessOptionsLogMode.fromValue,
      ),
    );
  }
}
