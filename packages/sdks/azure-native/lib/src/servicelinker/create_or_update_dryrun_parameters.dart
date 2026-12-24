import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_key_info_base.dart';
import 'azure_resource.dart';
import 'configuration_info.dart';
import 'confluent_bootstrap_server.dart';
import 'confluent_schema_registry.dart';
import 'easy_auth_microsoft_entra_idauth_info.dart';
import 'public_network_solution.dart';
import 'secret_auth_info.dart';
import 'secret_store.dart';
import 'self_hosted_server.dart';
import 'service_principal_certificate_auth_info.dart';
import 'service_principal_secret_auth_info.dart';
import 'system_assigned_identity_auth_info.dart';
import 'user_account_auth_info.dart';
import 'user_assigned_identity_auth_info.dart';
import 'vnet_solution.dart';

/// The dryrun parameters for creation or update a linker
class const CreateOrUpdateDryrunParameters({
  /// The name of action for you dryrun job.
  /// Expected value is 'createOrUpdate'.
  required final pulumi.Input<String> actionName,

  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<dynamic>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfo?>? configurationInfo,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolution?>? publicNetworkSolution,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStore?>? secretStore,

  /// The target service properties
  final pulumi.Input<dynamic>? targetService,

  /// The VNet solution.
  final pulumi.Input<VNetSolution?>? vNetSolution,
}) {
  /// Typed view of [authInfo].
  pulumi.Output<CreateOrUpdateDryrunParametersAuthInfoUnion?>?
  get authInfoValue => switch (authInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<CreateOrUpdateDryrunParametersAuthInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : CreateOrUpdateDryrunParametersAuthInfoUnion.fromValue(value),
      ),
  };

  /// Typed view of [targetService].
  pulumi.Output<CreateOrUpdateDryrunParametersTargetServiceUnion?>?
  get targetServiceValue => switch (targetService) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<CreateOrUpdateDryrunParametersTargetServiceUnion?>(
            input,
            (value) => value == null
                ? null
                : CreateOrUpdateDryrunParametersTargetServiceUnion.fromValue(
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
            ConfigurationInfo,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolution,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'targetService': ?targetService,
      'vNetSolution':
          ?pulumi.Input.mapOptionalInputValue<
            VNetSolution,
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
        (value) => value,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfo.fromMap,
      ),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolution.fromMap,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStore.fromMap,
      ),
      targetService: pulumi.decodeOptionalInput(
        map['targetService'],
        (value) => value,
      ),
      vNetSolution: pulumi.decodeOptionalObjectInput(
        map['vNetSolution'],
        VNetSolution.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class CreateOrUpdateDryrunParametersAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreateOrUpdateDryrunParametersAuthInfoUnion item => item,
    AccessKeyInfoBase item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsAccessKeyInfoBase(item),
    EasyAuthMicrosoftEntraIDAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
        item,
      ),
    SecretAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsSecretAuthInfo(item),
    ServicePrincipalCertificateAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
        item,
      ),
    ServicePrincipalSecretAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalSecretAuthInfo(
        item,
      ),
    SystemAssignedIdentityAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
        item,
      ),
    UserAccountAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAccountAuthInfo(item),
    UserAssignedIdentityAuthInfo item =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAssignedIdentityAuthInfo(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      CreateOrUpdateDryrunParametersAuthInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreateOrUpdateDryrunParametersAuthInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsAccessKeyInfoBase(
        AccessKeyInfoBase.fromMap(map),
      ),
    'easyAuthMicrosoftEntraID' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
        EasyAuthMicrosoftEntraIDAuthInfo.fromMap(map),
      ),
    'secret' => CreateOrUpdateDryrunParametersAuthInfoUnionAsSecretAuthInfo(
      SecretAuthInfo.fromMap(map),
    ),
    'servicePrincipalCertificate' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
        ServicePrincipalCertificateAuthInfo.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalSecretAuthInfo(
        ServicePrincipalSecretAuthInfo.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
        SystemAssignedIdentityAuthInfo.fromMap(map),
      ),
    'userAccount' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAccountAuthInfo(
        UserAccountAuthInfo.fromMap(map),
      ),
    'userAssignedIdentity' =>
      CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAssignedIdentityAuthInfo(
        UserAssignedIdentityAuthInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateOrUpdateDryrunParametersAuthInfoUnion discriminator',
    ),
  };
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsAccessKeyInfoBase(
  final AccessKeyInfoBase value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
  final EasyAuthMicrosoftEntraIDAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsSecretAuthInfo(
  final SecretAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
  final ServicePrincipalCertificateAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsServicePrincipalSecretAuthInfo(
  final ServicePrincipalSecretAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
  final SystemAssignedIdentityAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAccountAuthInfo(
  final UserAccountAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersAuthInfoUnionAsUserAssignedIdentityAuthInfo(
  final UserAssignedIdentityAuthInfo value,
) extends CreateOrUpdateDryrunParametersAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class CreateOrUpdateDryrunParametersTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    CreateOrUpdateDryrunParametersTargetServiceUnion item => item,
    AzureResource item =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsAzureResource(item),
    ConfluentBootstrapServer item =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentBootstrapServer(
        item,
      ),
    ConfluentSchemaRegistry item =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentSchemaRegistry(
        item,
      ),
    SelfHostedServer item =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsSelfHostedServer(item),
    Map map => pulumi.decodeObject(
      map,
      CreateOrUpdateDryrunParametersTargetServiceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid CreateOrUpdateDryrunParametersTargetServiceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsAzureResource(
        AzureResource.fromMap(map),
      ),
    'ConfluentBootstrapServer' =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentBootstrapServer(
        ConfluentBootstrapServer.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentSchemaRegistry(
        ConfluentSchemaRegistry.fromMap(map),
      ),
    'SelfHostedServer' =>
      CreateOrUpdateDryrunParametersTargetServiceUnionAsSelfHostedServer(
        SelfHostedServer.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown CreateOrUpdateDryrunParametersTargetServiceUnion discriminator',
    ),
  };
}

final class const CreateOrUpdateDryrunParametersTargetServiceUnionAsAzureResource(
  final AzureResource value,
) extends CreateOrUpdateDryrunParametersTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentBootstrapServer(
  final ConfluentBootstrapServer value,
) extends CreateOrUpdateDryrunParametersTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersTargetServiceUnionAsConfluentSchemaRegistry(
  final ConfluentSchemaRegistry value,
) extends CreateOrUpdateDryrunParametersTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const CreateOrUpdateDryrunParametersTargetServiceUnionAsSelfHostedServer(
  final SelfHostedServer value,
) extends CreateOrUpdateDryrunParametersTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
