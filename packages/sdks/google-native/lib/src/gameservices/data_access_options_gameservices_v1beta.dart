// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_access_options_log_mode_gameservices_v1beta.dart';

/// Write a Data Access (Gin) log
class const DataAccessOptionsGameservicesV1beta({
  final pulumi.Input<DataAccessOptionsLogModeGameservicesV1beta?>? logMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logMode':
          ?pulumi.Input.mapOptionalInputValue<
            DataAccessOptionsLogModeGameservicesV1beta,
            String
          >(logMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logMode: pulumi.decodeEnumOptionalInput(
        map['logMode'],
        DataAccessOptionsLogModeGameservicesV1beta.fromValue,
      ),
    );
  }
}
