// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_credential_response.dart';
import 'identity_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCredentialSet.
class const GetCredentialSetResult({
  /// List of authentication credentials stored for an upstream.
  /// Usually consists of a primary and an optional secondary credential.
  final List<AuthCredentialResponse>? authCredentials,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of credential store resource.
  final String? creationDate,

  /// The resource ID.
  final String? id,

  /// Identities associated with the resource. This is used to access the KeyVault secrets.
  final IdentityPropertiesResponse? identity,

  /// The credentials are stored for this upstream or login server.
  final String? loginServer,

  /// The name of the resource.
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authCredentials': ?switch (authCredentials) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AuthCredentialResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'loginServer': ?loginServer,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCredentials: pulumi.decodeOptional(
        map['authCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, AuthCredentialResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityPropertiesResponse.fromMap,
      ),
      loginServer: pulumi.decodeOptional(
        map['loginServer'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
