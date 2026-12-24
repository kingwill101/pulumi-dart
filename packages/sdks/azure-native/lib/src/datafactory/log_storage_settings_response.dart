// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';

/// (Deprecated. Please use LogSettings) Log storage settings.
class const LogStorageSettingsResponse({
  /// Specifies whether to enable reliable logging. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableReliableLogging,

  /// Log storage linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// Gets or sets the log level, support: Info, Warning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? logLevel,

  /// The path to storage for storing detailed logs of activity execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableReliableLogging': ?enableReliableLogging,
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logLevel': ?logLevel,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableReliableLogging: pulumi.decodeOptionalInput(
        map['enableReliableLogging'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logLevel: pulumi.decodeOptionalInput(map['logLevel'], (value) => value),
      path: pulumi.decodeOptionalInput(map['path'], (value) => value),
    );
  }
}
