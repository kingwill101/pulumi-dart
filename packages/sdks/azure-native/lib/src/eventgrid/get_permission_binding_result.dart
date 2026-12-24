// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getPermissionBinding.
class const GetPermissionBindingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of the client group resource that the permission is bound to.
  /// The client group needs to be a resource under the same namespace the permission binding is a part of.
  final String? clientGroupName,

  /// Description for the Permission Binding resource.
  final String? description,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Name of the resource.
  final String? name,

  /// The allowed permission.
  final String? permission,

  /// Provisioning state of the PermissionBinding resource.
  final String? provisioningState,

  /// The system metadata relating to the Event Grid resource.
  final SystemDataResponse? systemData,

  /// The name of the Topic Space resource that the permission is bound to.
  /// The Topic space needs to be a resource under the same namespace the permission binding is a part of.
  final String? topicSpaceName,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientGroupName': ?clientGroupName,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'permission': ?permission,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'topicSpaceName': ?topicSpaceName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientGroupName: pulumi.decodeOptional(
        map['clientGroupName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permission: pulumi.decodeOptional(map['permission'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      topicSpaceName: pulumi.decodeOptional(
        map['topicSpaceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
