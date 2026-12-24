import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_key_info_base_response.dart';
import 'azure_resource_response.dart';
import 'configuration_info_response.dart';
import 'confluent_bootstrap_server_response.dart';
import 'confluent_schema_registry_response.dart';
import 'easy_auth_microsoft_entra_idauth_info_response.dart';
import 'public_network_solution_response.dart';
import 'secret_auth_info_response.dart';
import 'secret_store_response.dart';
import 'self_hosted_server_response.dart';
import 'service_principal_certificate_auth_info_response.dart';
import 'service_principal_secret_auth_info_response.dart';
import 'system_assigned_identity_auth_info_response.dart';
import 'system_data_response.dart';
import 'user_account_auth_info_response.dart';
import 'user_assigned_identity_auth_info_response.dart';
import 'vnet_solution_response.dart';

/// Result data returned by getConnector.
class const GetConnectorResult({
  /// The authentication type.
  final dynamic authInfo,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The application client type
  final String? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final ConfigurationInfoResponse? configurationInfo,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The provisioning state.
  final String? provisioningState,

  /// The network solution.
  final PublicNetworkSolutionResponse? publicNetworkSolution,

  /// connection scope in source service.
  final String? scope,

  /// An option to store secret value in secure place
  final SecretStoreResponse? secretStore,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The target service properties
  final dynamic targetService,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The VNet solution.
  final VNetSolutionResponse? vNetSolution,
}) {
  /// Typed view of [authInfo].
  GetConnectorResultAuthInfoUnion? get authInfoValue => pulumi.decodeOptional(
    authInfo,
    GetConnectorResultAuthInfoUnion.fromValue,
  );

  /// Typed view of [targetService].
  GetConnectorResultTargetServiceUnion? get targetServiceValue =>
      pulumi.decodeOptional(
        targetService,
        GetConnectorResultTargetServiceUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authInfo': ?authInfo,
      'azureApiVersion': ?azureApiVersion,
      'clientType': ?clientType,
      'configurationInfo': ?configurationInfo?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publicNetworkSolution': ?publicNetworkSolution?.toMap(),
      'scope': ?scope,
      'secretStore': ?secretStore?.toMap(),
      'systemData': ?systemData?.toMap(),
      'targetService': ?targetService,
      'type': ?type,
      'vNetSolution': ?vNetSolution?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authInfo: pulumi.decodeOptional(map['authInfo'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientType: pulumi.decodeOptional(map['clientType'], pulumi.decodeString),
      configurationInfo: pulumi.decodeNullableObject(
        map['configurationInfo'],
        ConfigurationInfoResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeNullableObject(
        map['publicNetworkSolution'],
        PublicNetworkSolutionResponse.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeNullableObject(
        map['secretStore'],
        SecretStoreResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetService: pulumi.decodeOptional(
        map['targetService'],
        (value) => value,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vNetSolution: pulumi.decodeNullableObject(
        map['vNetSolution'],
        VNetSolutionResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class GetConnectorResultAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConnectorResultAuthInfoUnion item => item,
    AccessKeyInfoBaseResponse item =>
      GetConnectorResultAuthInfoUnionAsAccessKeyInfoBaseResponse(item),
    EasyAuthMicrosoftEntraIDAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        item,
      ),
    SecretAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsSecretAuthInfoResponse(item),
    ServicePrincipalCertificateAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        item,
      ),
    ServicePrincipalSecretAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        item,
      ),
    SystemAssignedIdentityAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        item,
      ),
    UserAccountAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsUserAccountAuthInfoResponse(item),
    UserAssignedIdentityAuthInfoResponse item =>
      GetConnectorResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetConnectorResultAuthInfoUnion.fromMap,
    ),
    _ => throw FormatException('Invalid GetConnectorResultAuthInfoUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' => GetConnectorResultAuthInfoUnionAsAccessKeyInfoBaseResponse(
      AccessKeyInfoBaseResponse.fromMap(map),
    ),
    'easyAuthMicrosoftEntraID' =>
      GetConnectorResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        EasyAuthMicrosoftEntraIDAuthInfoResponse.fromMap(map),
      ),
    'secret' => GetConnectorResultAuthInfoUnionAsSecretAuthInfoResponse(
      SecretAuthInfoResponse.fromMap(map),
    ),
    'servicePrincipalCertificate' =>
      GetConnectorResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        ServicePrincipalCertificateAuthInfoResponse.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      GetConnectorResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        ServicePrincipalSecretAuthInfoResponse.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      GetConnectorResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        SystemAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    'userAccount' =>
      GetConnectorResultAuthInfoUnionAsUserAccountAuthInfoResponse(
        UserAccountAuthInfoResponse.fromMap(map),
      ),
    'userAssignedIdentity' =>
      GetConnectorResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
        UserAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConnectorResultAuthInfoUnion discriminator',
    ),
  };
}

final class const GetConnectorResultAuthInfoUnionAsAccessKeyInfoBaseResponse(
  final AccessKeyInfoBaseResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const GetConnectorResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
  final EasyAuthMicrosoftEntraIDAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const GetConnectorResultAuthInfoUnionAsSecretAuthInfoResponse(
  final SecretAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const GetConnectorResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
  final ServicePrincipalCertificateAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const GetConnectorResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
  final ServicePrincipalSecretAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const GetConnectorResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
  final SystemAssignedIdentityAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const GetConnectorResultAuthInfoUnionAsUserAccountAuthInfoResponse(
  final UserAccountAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const GetConnectorResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
  final UserAssignedIdentityAuthInfoResponse value,
) extends GetConnectorResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class GetConnectorResultTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConnectorResultTargetServiceUnion item => item,
    AzureResourceResponse item =>
      GetConnectorResultTargetServiceUnionAsAzureResourceResponse(item),
    ConfluentBootstrapServerResponse item =>
      GetConnectorResultTargetServiceUnionAsConfluentBootstrapServerResponse(
        item,
      ),
    ConfluentSchemaRegistryResponse item =>
      GetConnectorResultTargetServiceUnionAsConfluentSchemaRegistryResponse(
        item,
      ),
    SelfHostedServerResponse item =>
      GetConnectorResultTargetServiceUnionAsSelfHostedServerResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetConnectorResultTargetServiceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetConnectorResultTargetServiceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' =>
      GetConnectorResultTargetServiceUnionAsAzureResourceResponse(
        AzureResourceResponse.fromMap(map),
      ),
    'ConfluentBootstrapServer' =>
      GetConnectorResultTargetServiceUnionAsConfluentBootstrapServerResponse(
        ConfluentBootstrapServerResponse.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      GetConnectorResultTargetServiceUnionAsConfluentSchemaRegistryResponse(
        ConfluentSchemaRegistryResponse.fromMap(map),
      ),
    'SelfHostedServer' =>
      GetConnectorResultTargetServiceUnionAsSelfHostedServerResponse(
        SelfHostedServerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConnectorResultTargetServiceUnion discriminator',
    ),
  };
}

final class const GetConnectorResultTargetServiceUnionAsAzureResourceResponse(
  final AzureResourceResponse value,
) extends GetConnectorResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const GetConnectorResultTargetServiceUnionAsConfluentBootstrapServerResponse(
  final ConfluentBootstrapServerResponse value,
) extends GetConnectorResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const GetConnectorResultTargetServiceUnionAsConfluentSchemaRegistryResponse(
  final ConfluentSchemaRegistryResponse value,
) extends GetConnectorResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const GetConnectorResultTargetServiceUnionAsSelfHostedServerResponse(
  final SelfHostedServerResponse value,
) extends GetConnectorResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
