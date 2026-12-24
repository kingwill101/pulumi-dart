// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';
import 'server_properties_response.dart';

/// Output for connect to MySQL type source
class const ConnectToSourceNonSqlTaskOutputResponse({
  /// List of databases on the server
  required final pulumi.Input<List<String>> databases,

  /// Result identifier
  required final pulumi.Input<String> id,

  /// Server properties
  required final pulumi.Input<ServerPropertiesResponse> serverProperties,

  /// Server brand version
  required final pulumi.Input<String> sourceServerBrandVersion,

  /// Validation errors associated with the task
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases': databases,
      'id': id,
      'serverProperties':
          pulumi.Input.mapInputValue<
            ServerPropertiesResponse,
            Map<String, dynamic>
          >(serverProperties, (value) => value.toMap()),
      'sourceServerBrandVersion': sourceServerBrandVersion,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      serverProperties: pulumi.decodeObjectInput(
        map['serverProperties'],
        ServerPropertiesResponse.fromMap,
      ),
      sourceServerBrandVersion: pulumi.decodeInput(
        map['sourceServerBrandVersion'],
        pulumi.decodeString,
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
