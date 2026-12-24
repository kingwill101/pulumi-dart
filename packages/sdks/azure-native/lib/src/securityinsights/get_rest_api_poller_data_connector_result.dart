import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_auth_model_response.dart';
import 'awsauth_model_response.dart';
import 'basic_auth_model_response.dart';
import 'ccp_response_config_response.dart';
import 'dcrconfiguration_response.dart';
import 'gcpauth_model_response.dart';
import 'generic_blob_sbs_auth_model_response.dart';
import 'git_hub_auth_model_response.dart';
import 'jwt_auth_model_response.dart';
import 'none_auth_model_response.dart';
import 'oauth_model_response.dart';
import 'oracle_auth_model_response.dart';
import 'rest_api_poller_request_config_response.dart';
import 'rest_api_poller_request_paging_config_response.dart';
import 'session_auth_model_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRestApiPollerDataConnector.
class const GetRestApiPollerDataConnectorResult({
  /// The add on attributes. The key name will become attribute name (a column) and the value will become the attribute value in the payload.
  final Map<String, String>? addOnAttributes,

  /// The a authentication model.
  final dynamic auth,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The connector definition name (the dataConnectorDefinition resource id).
  final String? connectorDefinitionName,

  /// The Log Analytics table destination.
  final String? dataType,

  /// The DCR related properties.
  final DCRConfigurationResponse? dcrConfig,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Indicates whether the connector is active or not.
  final bool? isActive,

  /// The kind of the data connector
  /// Expected value is 'RestApiPoller'.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// The paging configuration.
  final RestApiPollerRequestPagingConfigResponse? paging,

  /// The request configuration.
  final RestApiPollerRequestConfigResponse? request,

  /// The response configuration.
  final CcpResponseConfigResponse? response,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [auth].
  GetRestApiPollerDataConnectorResultAuthUnion? get authValue =>
      pulumi.decodeOptional(
        auth,
        GetRestApiPollerDataConnectorResultAuthUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnAttributes': ?addOnAttributes,
      'auth': ?auth,
      'azureApiVersion': ?azureApiVersion,
      'connectorDefinitionName': ?connectorDefinitionName,
      'dataType': ?dataType,
      'dcrConfig': ?dcrConfig?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'isActive': ?isActive,
      'kind': ?kind,
      'name': ?name,
      'paging': ?paging?.toMap(),
      'request': ?request?.toMap(),
      'response': ?response?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnAttributes: pulumi.decodeOptional(
        map['addOnAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      auth: pulumi.decodeOptional(map['auth'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectorDefinitionName: pulumi.decodeOptional(
        map['connectorDefinitionName'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptional(map['dataType'], pulumi.decodeString),
      dcrConfig: pulumi.decodeNullableObject(
        map['dcrConfig'],
        DCRConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isActive: pulumi.decodeOptional(map['isActive'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      paging: pulumi.decodeNullableObject(
        map['paging'],
        RestApiPollerRequestPagingConfigResponse.fromMap,
      ),
      request: pulumi.decodeNullableObject(
        map['request'],
        RestApiPollerRequestConfigResponse.fromMap,
      ),
      response: pulumi.decodeNullableObject(
        map['response'],
        CcpResponseConfigResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetRestApiPollerDataConnectorResultAuthUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetRestApiPollerDataConnectorResultAuthUnion item => item,
    ApiKeyAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsApiKeyAuthModelResponse(
        item,
      ),
    AWSAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsAWSAuthModelResponse(item),
    BasicAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsBasicAuthModelResponse(
        item,
      ),
    GCPAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsGCPAuthModelResponse(item),
    GitHubAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsGitHubAuthModelResponse(
        item,
      ),
    JwtAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsJwtAuthModelResponse(item),
    NoneAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsNoneAuthModelResponse(item),
    OAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsOAuthModelResponse(item),
    OracleAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsOracleAuthModelResponse(
        item,
      ),
    GenericBlobSbsAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsGenericBlobSbsAuthModelResponse(
        item,
      ),
    SessionAuthModelResponse item =>
      GetRestApiPollerDataConnectorResultAuthUnionAsSessionAuthModelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetRestApiPollerDataConnectorResultAuthUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetRestApiPollerDataConnectorResultAuthUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'APIKey' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsApiKeyAuthModelResponse(
        ApiKeyAuthModelResponse.fromMap(map),
      ),
    'AWS' => GetRestApiPollerDataConnectorResultAuthUnionAsAWSAuthModelResponse(
      AWSAuthModelResponse.fromMap(map),
    ),
    'Basic' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsBasicAuthModelResponse(
        BasicAuthModelResponse.fromMap(map),
      ),
    'GCP' => GetRestApiPollerDataConnectorResultAuthUnionAsGCPAuthModelResponse(
      GCPAuthModelResponse.fromMap(map),
    ),
    'GitHub' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsGitHubAuthModelResponse(
        GitHubAuthModelResponse.fromMap(map),
      ),
    'JwtToken' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsJwtAuthModelResponse(
        JwtAuthModelResponse.fromMap(map),
      ),
    'None' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsNoneAuthModelResponse(
        NoneAuthModelResponse.fromMap(map),
      ),
    'OAuth2' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsOAuthModelResponse(
        OAuthModelResponse.fromMap(map),
      ),
    'Oracle' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsOracleAuthModelResponse(
        OracleAuthModelResponse.fromMap(map),
      ),
    'ServiceBus' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsGenericBlobSbsAuthModelResponse(
        GenericBlobSbsAuthModelResponse.fromMap(map),
      ),
    'Session' =>
      GetRestApiPollerDataConnectorResultAuthUnionAsSessionAuthModelResponse(
        SessionAuthModelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetRestApiPollerDataConnectorResultAuthUnion discriminator',
    ),
  };
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsApiKeyAuthModelResponse(
  final ApiKeyAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'APIKey', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsAWSAuthModelResponse(
  final AWSAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AWS', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsBasicAuthModelResponse(
  final BasicAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Basic', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsGCPAuthModelResponse(
  final GCPAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GCP', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsGitHubAuthModelResponse(
  final GitHubAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GitHub', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsJwtAuthModelResponse(
  final JwtAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JwtToken', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsNoneAuthModelResponse(
  final NoneAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'None', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsOAuthModelResponse(
  final OAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OAuth2', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsOracleAuthModelResponse(
  final OracleAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Oracle', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsGenericBlobSbsAuthModelResponse(
  final GenericBlobSbsAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceBus', ...value.toMap()};
}

final class const GetRestApiPollerDataConnectorResultAuthUnionAsSessionAuthModelResponse(
  final SessionAuthModelResponse value,
) extends GetRestApiPollerDataConnectorResultAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Session', ...value.toMap()};
}
