// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_list_gateway_debug_credentials_args_doc}
/// Arguments for listGatewayDebugCredentials.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_list_gateway_debug_credentials_args_doc}
class const ListGatewayDebugCredentialsArgs({
  /// Full resource Id of an API.
  required final pulumi.Input<String> apiId,

  /// Credentials expiration in ISO8601 format. Maximum duration of the credentials is PT1H. When property is not specified, them value PT1H is used.
  final pulumi.Input<String?>? credentialsExpireAfter,

  /// Gateway entity identifier. Must be unique in the current API Management service instance. Must not have value 'managed'
  required final pulumi.Input<String> gatewayId,

  /// Purposes of debug credential.
  required final pulumi.Input<List<dynamic>> purposes,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'credentialsExpireAfter': ?credentialsExpireAfter,
      'gatewayId': gatewayId,
      'purposes': purposes,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      credentialsExpireAfter: pulumi.decodeOptionalInput(
        map['credentialsExpireAfter'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      purposes: pulumi.decodeInput(
        map['purposes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
