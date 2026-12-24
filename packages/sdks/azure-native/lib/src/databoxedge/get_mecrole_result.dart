// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMECRole.
class const GetMECRoleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Activation key of the MEC.
  final AsymmetricEncryptedSecretResponse? connectionString,

  /// Controller Endpoint.
  final String? controllerEndpoint,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Role type.
  /// Expected value is 'MEC'.
  final String? kind,

  /// The object name.
  final String? name,

  /// Unique Id of the Resource.
  final String? resourceUniqueId,

  /// Role status.
  final String? roleStatus,

  /// Metadata pertaining to creation and last modification of Role
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionString': ?connectionString?.toMap(),
      'controllerEndpoint': ?controllerEndpoint,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'resourceUniqueId': ?resourceUniqueId,
      'roleStatus': ?roleStatus,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeNullableObject(
        map['connectionString'],
        AsymmetricEncryptedSecretResponse.fromMap,
      ),
      controllerEndpoint: pulumi.decodeOptional(
        map['controllerEndpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceUniqueId: pulumi.decodeOptional(
        map['resourceUniqueId'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeOptional(map['roleStatus'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
