// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Generic object modeling results of script execution.
class const ScriptStatusResponse({
  /// ACI resource Id.
  required final pulumi.Input<String> containerInstanceId,

  /// End time of the script execution.
  required final pulumi.Input<String> endTime,

  /// Error that is relayed from the script execution.
  final pulumi.Input<ErrorDetailResponse?>? error,

  /// Time the deployment script resource will expire.
  required final pulumi.Input<String> expirationTime,

  /// Start time of the script execution.
  required final pulumi.Input<String> startTime,

  /// Storage account resource Id.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerInstanceId': containerInstanceId,
      'endTime': endTime,
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'expirationTime': expirationTime,
      'startTime': startTime,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerInstanceId: pulumi.decodeInput(
        map['containerInstanceId'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      expirationTime: pulumi.decodeInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
