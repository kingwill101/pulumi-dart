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
import 'user_account_auth_info_response.dart';
import 'user_assigned_identity_auth_info_response.dart';
import 'vnet_solution_response.dart';

/// The dryrun parameters for creation or update a linker
class const CreateOrUpdateDryrunParametersResponse({
  /// The name of action for you dryrun job.
  /// Expected value is 'createOrUpdate'.
  required final pulumi.Input<String> actionName,

  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<String?>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfoResponse?>? configurationInfo,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolutionResponse?>? publicNetworkSolution,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStoreResponse?>? secretStore,

  /// The target service properties
  final pulumi.Input<dynamic>? targetService,

  /// The VNet solution.
  final pulumi.Input<VNetSolutionResponse?>? vNetSolution,
}) {
  /// Typed view of [authInfo].
  pulumi.Output<CreateOrUpdateDryrunParametersResponseAuthInfoUnion?>?
  get authInfoValue => switch (authInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        CreateOrUpdateDryrunParametersResponseAuthInfoUnion?
      >(
        input,
        (value) => value == null
            ? null
            : CreateOrUpdateDryrunParametersResponseAuthInfoUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [targetService].
  pulumi.Output<CreateOrUpdateDryrunParametersResponseTargetServiceUnion?>?
  get targetServiceValue => switch (targetService) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        CreateOrUpdateDryrunParametersResponseTargetServiceUnion?
      >(
        input,
        (value) => value == null
            ? null
            : CreateOrUpdateDryrunParametersResponseTargetServiceUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'authInfo': ?authInfo,
      'clientType': ?clientType,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationInfoResponse,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolutionResponse,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreResponse,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'targetService': ?targetService,
      'vNetSolution':
          ?pulumi.Input.mapOptionalInputValue<
            VNetSolutionResponse,
            Map<String, dynamic>
          >(vNetSolution, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      authInfo: pulumi.decodeOptionalInput(map['authInfo'], (value) => value),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfoResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolutionResponse.fromMap,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStoreResponse.fromMap,
      ),
      targetService: pulumi.decodeOptionalInput(
        map['targetService'],
        (value) => value,
      ),
      vNetSolution: pulumi.decodeOptionalObjectInput(
        map['vNetSolution'],
        VNetSolutionResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class CreateOrUpdateDryrunParametersResponseAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreateOrUpdateDryrunParametersResponseAuthInfoUnion item => item,
    AccessKeyInfoBaseResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsAccessKeyInfoBaseResponse(
        item,
      ),
    EasyAuthMicrosoftEntraIDAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        item,
      ),
    SecretAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSecretAuthInfoResponse(
        item,
      ),
    ServicePrincipalCertificateAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        item,
      ),
    ServicePrincipalSecretAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        item,
      ),
    SystemAssignedIdentityAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        item,
      ),
    UserAccountAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAccountAuthInfoResponse(
        item,
      ),
    UserAssignedIdentityAuthInfoResponse item =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CreateOrUpdateDryrunParametersResponseAuthInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreateOrUpdateDryrunParametersResponseAuthInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsAccessKeyInfoBaseResponse(
        AccessKeyInfoBaseResponse.fromMap(map),
      ),
    'easyAuthMicrosoftEntraID' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
        EasyAuthMicrosoftEntraIDAuthInfoResponse.fromMap(map),
      ),
    'secret' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSecretAuthInfoResponse(
        SecretAuthInfoResponse.fromMap(map),
      ),
    'servicePrincipalCertificate' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
        ServicePrincipalCertificateAuthInfoResponse.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
        ServicePrincipalSecretAuthInfoResponse.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
        SystemAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    'userAccount' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAccountAuthInfoResponse(
        UserAccountAuthInfoResponse.fromMap(map),
      ),
    'userAssignedIdentity' =>
      CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
        UserAssignedIdentityAuthInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateOrUpdateDryrunParametersResponseAuthInfoUnion discriminator',
    ),
  };
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsAccessKeyInfoBaseResponse(
  final AccessKeyInfoBaseResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfoResponse(
  final EasyAuthMicrosoftEntraIDAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSecretAuthInfoResponse(
  final SecretAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalCertificateAuthInfoResponse(
  final ServicePrincipalCertificateAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsServicePrincipalSecretAuthInfoResponse(
  final ServicePrincipalSecretAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsSystemAssignedIdentityAuthInfoResponse(
  final SystemAssignedIdentityAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAccountAuthInfoResponse(
  final UserAccountAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersResponseAuthInfoUnionAsUserAssignedIdentityAuthInfoResponse(
  final UserAssignedIdentityAuthInfoResponse value,
) extends CreateOrUpdateDryrunParametersResponseAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class CreateOrUpdateDryrunParametersResponseTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreateOrUpdateDryrunParametersResponseTargetServiceUnion item => item,
    AzureResourceResponse item =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsAzureResourceResponse(
        item,
      ),
    ConfluentBootstrapServerResponse item =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentBootstrapServerResponse(
        item,
      ),
    ConfluentSchemaRegistryResponse item =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentSchemaRegistryResponse(
        item,
      ),
    SelfHostedServerResponse item =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsSelfHostedServerResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CreateOrUpdateDryrunParametersResponseTargetServiceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreateOrUpdateDryrunParametersResponseTargetServiceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsAzureResourceResponse(
        AzureResourceResponse.fromMap(map),
      ),
    'ConfluentBootstrapServer' =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentBootstrapServerResponse(
        ConfluentBootstrapServerResponse.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentSchemaRegistryResponse(
        ConfluentSchemaRegistryResponse.fromMap(map),
      ),
    'SelfHostedServer' =>
      CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsSelfHostedServerResponse(
        SelfHostedServerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateOrUpdateDryrunParametersResponseTargetServiceUnion discriminator',
    ),
  };
}

final class const CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsAzureResourceResponse(
  final AzureResourceResponse value,
) extends CreateOrUpdateDryrunParametersResponseTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentBootstrapServerResponse(
  final ConfluentBootstrapServerResponse value,
) extends CreateOrUpdateDryrunParametersResponseTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsConfluentSchemaRegistryResponse(
  final ConfluentSchemaRegistryResponse value,
) extends CreateOrUpdateDryrunParametersResponseTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersResponseTargetServiceUnionAsSelfHostedServerResponse(
  final SelfHostedServerResponse value,
) extends CreateOrUpdateDryrunParametersResponseTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
