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

/// {@template pulumi_servicelinker_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_connector_args_doc}
class const ConnectorArgs({
  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<dynamic>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfo?>? configurationInfo,

  /// The name of resource.
  final pulumi.Input<String?>? connectorName,

  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolution?>? publicNetworkSolution,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// connection scope in source service.
  final pulumi.Input<String?>? scope,

  /// An option to store secret value in secure place
  final pulumi.Input<SecretStore?>? secretStore,

  /// The ID of the target subscription.
  final pulumi.Input<String?>? subscriptionId,

  /// The target service properties
  final pulumi.Input<dynamic>? targetService,

  /// The VNet solution.
  final pulumi.Input<VNetSolution?>? vNetSolution,
}) {
  /// Typed view of [authInfo].
  pulumi.Output<ConnectorArgsAuthInfoUnion?>? get authInfoValue =>
      switch (authInfo) {
        null => null,
        final input => pulumi.decodeUnionInput<ConnectorArgsAuthInfoUnion?>(
          input,
          (value) => value == null
              ? null
              : ConnectorArgsAuthInfoUnion.fromValue(value),
        ),
      };

  /// Typed view of [targetService].
  pulumi.Output<ConnectorArgsTargetServiceUnion?>? get targetServiceValue =>
      switch (targetService) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ConnectorArgsTargetServiceUnion?>(
            input,
            (value) => value == null
                ? null
                : ConnectorArgsTargetServiceUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authInfo': ?authInfo,
      'clientType': ?clientType,
      'configurationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationInfo,
            Map<String, dynamic>
          >(configurationInfo, (value) => value.toMap()),
      'connectorName': ?connectorName,
      'location': location,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolution,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'secretStore':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStore,
            Map<String, dynamic>
          >(secretStore, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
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
      authInfo: pulumi.decodeOptionalInput(map['authInfo'], (value) => value),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        (value) => value,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfo.fromMap,
      ),
      connectorName: pulumi.decodeOptionalInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolution.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      secretStore: pulumi.decodeOptionalObjectInput(
        map['secretStore'],
        SecretStore.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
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
sealed class ConnectorArgsAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectorArgsAuthInfoUnion item => item,
    AccessKeyInfoBase item => ConnectorArgsAuthInfoUnionAsAccessKeyInfoBase(
      item,
    ),
    EasyAuthMicrosoftEntraIDAuthInfo item =>
      ConnectorArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(item),
    SecretAuthInfo item => ConnectorArgsAuthInfoUnionAsSecretAuthInfo(item),
    ServicePrincipalCertificateAuthInfo item =>
      ConnectorArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(item),
    ServicePrincipalSecretAuthInfo item =>
      ConnectorArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(item),
    SystemAssignedIdentityAuthInfo item =>
      ConnectorArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(item),
    UserAccountAuthInfo item => ConnectorArgsAuthInfoUnionAsUserAccountAuthInfo(
      item,
    ),
    UserAssignedIdentityAuthInfo item =>
      ConnectorArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(item),
    Map map => pulumi.decodeObject(map, ConnectorArgsAuthInfoUnion.fromMap),
    _ => throw FormatException('Invalid ConnectorArgsAuthInfoUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' => ConnectorArgsAuthInfoUnionAsAccessKeyInfoBase(
      AccessKeyInfoBase.fromMap(map),
    ),
    'easyAuthMicrosoftEntraID' =>
      ConnectorArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
        EasyAuthMicrosoftEntraIDAuthInfo.fromMap(map),
      ),
    'secret' => ConnectorArgsAuthInfoUnionAsSecretAuthInfo(
      SecretAuthInfo.fromMap(map),
    ),
    'servicePrincipalCertificate' =>
      ConnectorArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
        ServicePrincipalCertificateAuthInfo.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      ConnectorArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(
        ServicePrincipalSecretAuthInfo.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      ConnectorArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
        SystemAssignedIdentityAuthInfo.fromMap(map),
      ),
    'userAccount' => ConnectorArgsAuthInfoUnionAsUserAccountAuthInfo(
      UserAccountAuthInfo.fromMap(map),
    ),
    'userAssignedIdentity' =>
      ConnectorArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(
        UserAssignedIdentityAuthInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectorArgsAuthInfoUnion discriminator',
    ),
  };
}

final class const ConnectorArgsAuthInfoUnionAsAccessKeyInfoBase(
  final AccessKeyInfoBase value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const ConnectorArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
  final EasyAuthMicrosoftEntraIDAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const ConnectorArgsAuthInfoUnionAsSecretAuthInfo(
  final SecretAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const ConnectorArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
  final ServicePrincipalCertificateAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const ConnectorArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(
  final ServicePrincipalSecretAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const ConnectorArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
  final SystemAssignedIdentityAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const ConnectorArgsAuthInfoUnionAsUserAccountAuthInfo(
  final UserAccountAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const ConnectorArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(
  final UserAssignedIdentityAuthInfo value,
) extends ConnectorArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class ConnectorArgsTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectorArgsTargetServiceUnion item => item,
    AzureResource item => ConnectorArgsTargetServiceUnionAsAzureResource(item),
    ConfluentBootstrapServer item =>
      ConnectorArgsTargetServiceUnionAsConfluentBootstrapServer(item),
    ConfluentSchemaRegistry item =>
      ConnectorArgsTargetServiceUnionAsConfluentSchemaRegistry(item),
    SelfHostedServer item => ConnectorArgsTargetServiceUnionAsSelfHostedServer(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ConnectorArgsTargetServiceUnion.fromMap,
    ),
    _ => throw FormatException('Invalid ConnectorArgsTargetServiceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' => ConnectorArgsTargetServiceUnionAsAzureResource(
      AzureResource.fromMap(map),
    ),
    'ConfluentBootstrapServer' =>
      ConnectorArgsTargetServiceUnionAsConfluentBootstrapServer(
        ConfluentBootstrapServer.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      ConnectorArgsTargetServiceUnionAsConfluentSchemaRegistry(
        ConfluentSchemaRegistry.fromMap(map),
      ),
    'SelfHostedServer' => ConnectorArgsTargetServiceUnionAsSelfHostedServer(
      SelfHostedServer.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ConnectorArgsTargetServiceUnion discriminator',
    ),
  };
}

final class const ConnectorArgsTargetServiceUnionAsAzureResource(
  final AzureResource value,
) extends ConnectorArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const ConnectorArgsTargetServiceUnionAsConfluentBootstrapServer(
  final ConfluentBootstrapServer value,
) extends ConnectorArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const ConnectorArgsTargetServiceUnionAsConfluentSchemaRegistry(
  final ConfluentSchemaRegistry value,
) extends ConnectorArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const ConnectorArgsTargetServiceUnionAsSelfHostedServer(
  final SelfHostedServer value,
) extends ConnectorArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
