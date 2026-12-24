// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_logger_args_doc}
/// The set of arguments for WorkspaceLogger.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_logger_args_doc}
class const WorkspaceLoggerArgs({
  /// The name and SendRule connection string of the event hub for azureEventHub logger.
  /// Instrumentation key for applicationInsights logger.
  final pulumi.Input<Map<String, String>?>? credentials,

  /// Logger description.
  final pulumi.Input<String?>? description,

  /// Whether records are buffered in the logger before publishing. Default is assumed to be true.
  final pulumi.Input<bool?>? isBuffered,

  /// Logger identifier. Must be unique in the API Management service instance.
  final pulumi.Input<String?>? loggerId,

  /// Logger type.
  required final pulumi.Input<dynamic> loggerType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Resource Id of a log target (either Azure Event Hub resource or Azure Application Insights resource).
  final pulumi.Input<String?>? resourceId,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials': ?credentials,
      'description': ?description,
      'isBuffered': ?isBuffered,
      'loggerId': ?loggerId,
      'loggerType': loggerType,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'serviceName': serviceName,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isBuffered: pulumi.decodeOptionalInput(
        map['isBuffered'],
        pulumi.decodeBool,
      ),
      loggerId: pulumi.decodeOptionalInput(
        map['loggerId'],
        pulumi.decodeString,
      ),
      loggerType: pulumi.decodeInput(map['loggerType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
