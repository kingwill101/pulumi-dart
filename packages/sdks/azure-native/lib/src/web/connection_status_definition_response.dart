// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_error_response.dart';

/// Connection status
class const ConnectionStatusDefinitionResponse({
  /// Connection error
  final pulumi.Input<ConnectionErrorResponse?>? error,

  /// The gateway status
  final pulumi.Input<String?>? status,

  /// Target of the error
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'status': ?status,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeOptionalObjectInput(
        map['error'],
        ConnectionErrorResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
