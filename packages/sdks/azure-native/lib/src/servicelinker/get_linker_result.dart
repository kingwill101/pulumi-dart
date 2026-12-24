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

/// Result data returned by getLinker.
class const GetLinkerResult({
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
  GetLinkerResultAuthInfoUnion? get authInfoValue =>
      pulumi.decodeOptional(authInfo, GetLinkerResultAuthInfoUnion.fromValue);

  /// Typed view of [targetService].
  GetLinkerResultTargetServiceUnion? get targetServiceValue =>
      pulumi.decodeOptional(
        targetService,
        GetLinkerResultTargetServiceUnion.fromValue,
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
sealed class GetLinkerResultAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetLinkerResultAuthInfoUnion item => item,
    AccessKeyInfoBaseResponse item =>
      GetLinkerResultAuthInfoUnionAsAccessKeyInfoBaseResponse(item),
    EasyAuthMicrosoftEntraIDAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        item,
      ),
    SecretAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsSecretAuthInfoResponse(item),
    ServicePrincipalCertificateAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        item,
      ),
    ServicePrincipalSecretAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        item,
      ),
    SystemAssignedIdentityAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        item,
      ),
    UserAccountAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsUserAccountAuthInfoResponse(item),
    UserAssignedIdentityAuthInfoResponse item =>
      GetLinkerResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(item),
    Map map => pulumi.decodeObject(map, GetLinkerResultAuthInfoUnion.fromMap),
    _ => throw FormatException('Invalid GetLinkerResultAuthInfoUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' => GetLinkerResultAuthInfoUnionAsAccessKeyInfoBaseResponse(
      AccessKeyInfoBaseResponse.fromMap(map),
    ),
    'easyAuthMicrosoftEntraID' =>
      GetLinkerResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        EasyAuthMicrosoftEntraIDAuthInfoResponse.fromMap(map),
      ),
    'secret' => GetLinkerResultAuthInfoUnionAsSecretAuthInfoResponse(
      SecretAuthInfoResponse.fromMap(map),
    ),
    'servicePrincipalCertificate' =>
      GetLinkerResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        ServicePrincipalCertificateAuthInfoResponse.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      GetLinkerResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        ServicePrincipalSecretAuthInfoResponse.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      GetLinkerResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        SystemAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    'userAccount' => GetLinkerResultAuthInfoUnionAsUserAccountAuthInfoResponse(
      UserAccountAuthInfoResponse.fromMap(map),
    ),
    'userAssignedIdentity' =>
      GetLinkerResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
        UserAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetLinkerResultAuthInfoUnion discriminator',
    ),
  };
}

final class const GetLinkerResultAuthInfoUnionAsAccessKeyInfoBaseResponse(
  final AccessKeyInfoBaseResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const GetLinkerResultAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
  final EasyAuthMicrosoftEntraIDAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const GetLinkerResultAuthInfoUnionAsSecretAuthInfoResponse(
  final SecretAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const GetLinkerResultAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
  final ServicePrincipalCertificateAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const GetLinkerResultAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
  final ServicePrincipalSecretAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const GetLinkerResultAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
  final SystemAssignedIdentityAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const GetLinkerResultAuthInfoUnionAsUserAccountAuthInfoResponse(
  final UserAccountAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const GetLinkerResultAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
  final UserAssignedIdentityAuthInfoResponse value,
) extends GetLinkerResultAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class GetLinkerResultTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetLinkerResultTargetServiceUnion item => item,
    AzureResourceResponse item =>
      GetLinkerResultTargetServiceUnionAsAzureResourceResponse(item),
    ConfluentBootstrapServerResponse item =>
      GetLinkerResultTargetServiceUnionAsConfluentBootstrapServerResponse(item),
    ConfluentSchemaRegistryResponse item =>
      GetLinkerResultTargetServiceUnionAsConfluentSchemaRegistryResponse(item),
    SelfHostedServerResponse item =>
      GetLinkerResultTargetServiceUnionAsSelfHostedServerResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetLinkerResultTargetServiceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetLinkerResultTargetServiceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' => GetLinkerResultTargetServiceUnionAsAzureResourceResponse(
      AzureResourceResponse.fromMap(map),
    ),
    'ConfluentBootstrapServer' =>
      GetLinkerResultTargetServiceUnionAsConfluentBootstrapServerResponse(
        ConfluentBootstrapServerResponse.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      GetLinkerResultTargetServiceUnionAsConfluentSchemaRegistryResponse(
        ConfluentSchemaRegistryResponse.fromMap(map),
      ),
    'SelfHostedServer' =>
      GetLinkerResultTargetServiceUnionAsSelfHostedServerResponse(
        SelfHostedServerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetLinkerResultTargetServiceUnion discriminator',
    ),
  };
}

final class const GetLinkerResultTargetServiceUnionAsAzureResourceResponse(
  final AzureResourceResponse value,
) extends GetLinkerResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const GetLinkerResultTargetServiceUnionAsConfluentBootstrapServerResponse(
  final ConfluentBootstrapServerResponse value,
) extends GetLinkerResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const GetLinkerResultTargetServiceUnionAsConfluentSchemaRegistryResponse(
  final ConfluentSchemaRegistryResponse value,
) extends GetLinkerResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const GetLinkerResultTargetServiceUnionAsSelfHostedServerResponse(
  final SelfHostedServerResponse value,
) extends GetLinkerResultTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
