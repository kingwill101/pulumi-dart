// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebAppDeploymentSlot.
class const GetWebAppDeploymentSlotResult({
  /// True if deployment is currently active, false if completed and null if not started.
  final bool? active,

  /// Who authored the deployment.
  final String? author,

  /// Author email.
  final String? authorEmail,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Who performed the deployment.
  final String? deployer,

  /// Details on deployment.
  final String? details,

  /// End time.
  final String? endTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// Details about deployment status.
  final String? message,

  /// The name of the resource
  final String? name,

  /// Start time.
  final String? startTime,

  /// Deployment status.
  final int? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'author': ?author,
      'authorEmail': ?authorEmail,
      'azureApiVersion': ?azureApiVersion,
      'deployer': ?deployer,
      'details': ?details,
      'endTime': ?endTime,
      'id': ?id,
      'kind': ?kind,
      'message': ?message,
      'name': ?name,
      'startTime': ?startTime,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptional(map['active'], pulumi.decodeBool),
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      authorEmail: pulumi.decodeOptional(
        map['authorEmail'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deployer: pulumi.decodeOptional(map['deployer'], pulumi.decodeString),
      details: pulumi.decodeOptional(map['details'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeInt),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
