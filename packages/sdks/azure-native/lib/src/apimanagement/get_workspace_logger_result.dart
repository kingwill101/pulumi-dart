// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceLogger.
class const GetWorkspaceLoggerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name and SendRule connection string of the event hub for azureEventHub logger.
  /// Instrumentation key for applicationInsights logger.
  final Map<String, String>? credentials,

  /// Logger description.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Whether records are buffered in the logger before publishing. Default is assumed to be true.
  final bool? isBuffered,

  /// Logger type.
  final String? loggerType,

  /// The name of the resource
  final String? name,

  /// Azure Resource Id of a log target (either Azure Event Hub resource or Azure Application Insights resource).
  final String? resourceId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'credentials': ?credentials,
      'description': ?description,
      'id': ?id,
      'isBuffered': ?isBuffered,
      'loggerType': ?loggerType,
      'name': ?name,
      'resourceId': ?resourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptional(
        map['credentials'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isBuffered: pulumi.decodeOptional(map['isBuffered'], pulumi.decodeBool),
      loggerType: pulumi.decodeOptional(map['loggerType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
