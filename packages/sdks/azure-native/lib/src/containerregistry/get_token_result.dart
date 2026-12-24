// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'token_credentials_properties_response.dart';

/// Result data returned by getToken.
class const GetTokenResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of scope map.
  final String? creationDate,

  /// The credentials that can be used for authenticating the token.
  final TokenCredentialsPropertiesResponse? credentials,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// The resource ID of the scope map to which the token will be associated with.
  final String? scopeMapId,

  /// The status of the token example enabled or disabled.
  final String? status,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'credentials': ?credentials?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scopeMapId': ?scopeMapId,
      'status': ?status,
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
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        TokenCredentialsPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scopeMapId: pulumi.decodeOptional(map['scopeMapId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
