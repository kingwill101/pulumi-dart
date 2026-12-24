// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flagship_flag_filter.dart';

/// {@template pulumi_index_get_flagship_flag_get_flagship_flag_args_doc}
/// Arguments for getFlagshipFlag.
/// {@endtemplate}
/// {@macro pulumi_index_get_flagship_flag_get_flagship_flag_args_doc}
class const GetFlagshipFlagArgs({
  /// Cloudflare account ID that owns the Flagship app.
  required final pulumi.Input<String> accountId,

  /// Flagship app ID returned when the app was created.
  required final pulumi.Input<String> appId,
  final pulumi.Input<GetFlagshipFlagFilter?>? filter,

  /// Case-sensitive key identifying the flag within the app.
  final pulumi.Input<String?>? flagKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appId': appId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetFlagshipFlagFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'flagKey': ?flagKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetFlagshipFlagFilter.fromMap,
      ),
      flagKey: pulumi.decodeOptionalInput(map['flagKey'], pulumi.decodeString),
    );
  }
}
