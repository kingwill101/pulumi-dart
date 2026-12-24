import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_auth_model.dart';
import 'awsauth_model.dart';
import 'basic_auth_model.dart';
import 'ccp_response_config.dart';
import 'dcrconfiguration.dart';
import 'gcpauth_model.dart';
import 'generic_blob_sbs_auth_model.dart';
import 'git_hub_auth_model.dart';
import 'jwt_auth_model.dart';
import 'none_auth_model.dart';
import 'oauth_model.dart';
import 'oracle_auth_model.dart';
import 'rest_api_poller_request_config.dart';
import 'rest_api_poller_request_paging_config.dart';
import 'session_auth_model.dart';

/// {@template pulumi_securityinsights_rest_api_poller_data_connector_args_doc}
/// The set of arguments for RestApiPollerDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_rest_api_poller_data_connector_args_doc}
class const RestApiPollerDataConnectorArgs({
  /// The add on attributes. The key name will become attribute name (a column) and the value will become the attribute value in the payload.
  final pulumi.Input<Map<String, String>?>? addOnAttributes,

  /// The a authentication model.
  required final pulumi.Input<dynamic> auth,

  /// The connector definition name (the dataConnectorDefinition resource id).
  required final pulumi.Input<String> connectorDefinitionName,

  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The Log Analytics table destination.
  final pulumi.Input<String?>? dataType,

  /// The DCR related properties.
  final pulumi.Input<DCRConfiguration?>? dcrConfig,

  /// Indicates whether the connector is active or not.
  final pulumi.Input<bool?>? isActive,

  /// The kind of the data connector
  /// Expected value is 'RestApiPoller'.
  required final pulumi.Input<String> kind,

  /// The paging configuration.
  final pulumi.Input<RestApiPollerRequestPagingConfig?>? paging,

  /// The request configuration.
  required final pulumi.Input<RestApiPollerRequestConfig> request,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The response configuration.
  final pulumi.Input<CcpResponseConfig?>? response,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [auth].
  pulumi.Output<RestApiPollerDataConnectorArgsAuthUnion> get authValue =>
      pulumi.decodeUnionInput<RestApiPollerDataConnectorArgsAuthUnion>(
        auth,
        RestApiPollerDataConnectorArgsAuthUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnAttributes': ?addOnAttributes,
      'auth': auth,
      'connectorDefinitionName': connectorDefinitionName,
      'dataConnectorId': ?dataConnectorId,
      'dataType': ?dataType,
      'dcrConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DCRConfiguration,
            Map<String, dynamic>
          >(dcrConfig, (value) => value.toMap()),
      'isActive': ?isActive,
      'kind': kind,
      'paging':
          ?pulumi.Input.mapOptionalInputValue<
            RestApiPollerRequestPagingConfig,
            Map<String, dynamic>
          >(paging, (value) => value.toMap()),
      'request':
          pulumi.Input.mapInputValue<
            RestApiPollerRequestConfig,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            CcpResponseConfig,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnAttributes: pulumi.decodeOptionalInput(
        map['addOnAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      auth: pulumi.decodeInput(map['auth'], (value) => value),
      connectorDefinitionName: pulumi.decodeInput(
        map['connectorDefinitionName'],
        pulumi.decodeString,
      ),
      dataConnectorId: pulumi.decodeOptionalInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      dcrConfig: pulumi.decodeOptionalObjectInput(
        map['dcrConfig'],
        DCRConfiguration.fromMap,
      ),
      isActive: pulumi.decodeOptionalInput(map['isActive'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      paging: pulumi.decodeOptionalObjectInput(
        map['paging'],
        RestApiPollerRequestPagingConfig.fromMap,
      ),
      request: pulumi.decodeObjectInput(
        map['request'],
        RestApiPollerRequestConfig.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        CcpResponseConfig.fromMap,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class RestApiPollerDataConnectorArgsAuthUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    RestApiPollerDataConnectorArgsAuthUnion item => item,
    ApiKeyAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsApiKeyAuthModel(item),
    AWSAuthModel item => RestApiPollerDataConnectorArgsAuthUnionAsAWSAuthModel(
      item,
    ),
    BasicAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsBasicAuthModel(item),
    GCPAuthModel item => RestApiPollerDataConnectorArgsAuthUnionAsGCPAuthModel(
      item,
    ),
    GitHubAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsGitHubAuthModel(item),
    JwtAuthModel item => RestApiPollerDataConnectorArgsAuthUnionAsJwtAuthModel(
      item,
    ),
    NoneAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsNoneAuthModel(item),
    OAuthModel item => RestApiPollerDataConnectorArgsAuthUnionAsOAuthModel(
      item,
    ),
    OracleAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsOracleAuthModel(item),
    GenericBlobSbsAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsGenericBlobSbsAuthModel(item),
    SessionAuthModel item =>
      RestApiPollerDataConnectorArgsAuthUnionAsSessionAuthModel(item),
    Map map => pulumi.decodeObject(
      map,
      RestApiPollerDataConnectorArgsAuthUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid RestApiPollerDataConnectorArgsAuthUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'APIKey' => RestApiPollerDataConnectorArgsAuthUnionAsApiKeyAuthModel(
      ApiKeyAuthModel.fromMap(map),
    ),
    'AWS' => RestApiPollerDataConnectorArgsAuthUnionAsAWSAuthModel(
      AWSAuthModel.fromMap(map),
    ),
    'Basic' => RestApiPollerDataConnectorArgsAuthUnionAsBasicAuthModel(
      BasicAuthModel.fromMap(map),
    ),
    'GCP' => RestApiPollerDataConnectorArgsAuthUnionAsGCPAuthModel(
      GCPAuthModel.fromMap(map),
    ),
    'GitHub' => RestApiPollerDataConnectorArgsAuthUnionAsGitHubAuthModel(
      GitHubAuthModel.fromMap(map),
    ),
    'JwtToken' => RestApiPollerDataConnectorArgsAuthUnionAsJwtAuthModel(
      JwtAuthModel.fromMap(map),
    ),
    'None' => RestApiPollerDataConnectorArgsAuthUnionAsNoneAuthModel(
      NoneAuthModel.fromMap(map),
    ),
    'OAuth2' => RestApiPollerDataConnectorArgsAuthUnionAsOAuthModel(
      OAuthModel.fromMap(map),
    ),
    'Oracle' => RestApiPollerDataConnectorArgsAuthUnionAsOracleAuthModel(
      OracleAuthModel.fromMap(map),
    ),
    'ServiceBus' =>
      RestApiPollerDataConnectorArgsAuthUnionAsGenericBlobSbsAuthModel(
        GenericBlobSbsAuthModel.fromMap(map),
      ),
    'Session' => RestApiPollerDataConnectorArgsAuthUnionAsSessionAuthModel(
      SessionAuthModel.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown RestApiPollerDataConnectorArgsAuthUnion discriminator',
    ),
  };
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsApiKeyAuthModel(
  final ApiKeyAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'APIKey', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsAWSAuthModel(
  final AWSAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AWS', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsBasicAuthModel(
  final BasicAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Basic', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsGCPAuthModel(
  final GCPAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GCP', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsGitHubAuthModel(
  final GitHubAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'GitHub', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsJwtAuthModel(
  final JwtAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'JwtToken', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsNoneAuthModel(
  final NoneAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'None', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsOAuthModel(
  final OAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'OAuth2', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsOracleAuthModel(
  final OracleAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Oracle', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsGenericBlobSbsAuthModel(
  final GenericBlobSbsAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ServiceBus', ...value.toMap()};
}

final class const RestApiPollerDataConnectorArgsAuthUnionAsSessionAuthModel(
  final SessionAuthModel value,
) extends RestApiPollerDataConnectorArgsAuthUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Session', ...value.toMap()};
}
