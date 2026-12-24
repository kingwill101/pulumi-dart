// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runbook_association_property_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebhook.
class const GetWebhookResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the creation time.
  final String? creationTime,

  /// Gets or sets the description.
  final String? description,

  /// Gets or sets the expiry time.
  final String? expiryTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the value of the enabled flag of the webhook.
  final bool? isEnabled,

  /// Gets or sets the last invoked time.
  final String? lastInvokedTime,

  /// Details of the user who last modified the Webhook
  final String? lastModifiedBy,

  /// Gets or sets the last modified time.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Gets or sets the parameters of the job that is created when the webhook calls the runbook it is associated with.
  final Map<String, String>? parameters,

  /// Gets or sets the name of the hybrid worker group the webhook job will run on.
  final String? runOn,

  /// Gets or sets the runbook the webhook is associated with.
  final RunbookAssociationPropertyResponse? runbook,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets or sets the webhook uri.
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'description': ?description,
      'expiryTime': ?expiryTime,
      'id': ?id,
      'isEnabled': ?isEnabled,
      'lastInvokedTime': ?lastInvokedTime,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'parameters': ?parameters,
      'runOn': ?runOn,
      'runbook': ?runbook?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expiryTime: pulumi.decodeOptional(map['expiryTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      lastInvokedTime: pulumi.decodeOptional(
        map['lastInvokedTime'],
        pulumi.decodeString,
      ),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runOn: pulumi.decodeOptional(map['runOn'], pulumi.decodeString),
      runbook: pulumi.decodeNullableObject(
        map['runbook'],
        RunbookAssociationPropertyResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
