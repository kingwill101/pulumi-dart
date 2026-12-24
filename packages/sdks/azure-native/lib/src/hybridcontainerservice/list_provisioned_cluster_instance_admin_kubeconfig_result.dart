// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_credential_response_response_error.dart';
import 'list_credential_response_response_properties.dart';

/// Result data returned by listProvisionedClusterInstanceAdminKubeconfig.
class const ListProvisionedClusterInstanceAdminKubeconfigResult({
  final ListCredentialResponseResponseError? error,

  /// Operation Id
  final String? id,

  /// Operation Name
  final String? name,
  final ListCredentialResponseResponseProperties? properties,

  /// ARM Resource Id of the provisioned cluster instance
  final String? resourceId,

  /// Provisioning state of the resource
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error': ?error?.toMap(),
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'resourceId': ?resourceId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeNullableObject(
        map['error'],
        ListCredentialResponseResponseError.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ListCredentialResponseResponseProperties.fromMap,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
