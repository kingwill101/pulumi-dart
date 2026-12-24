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

/// {@template pulumi_servicelinker_linker_args_doc}
/// The set of arguments for Linker.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_linker_args_doc}
class const LinkerArgs({
  /// The authentication type.
  final pulumi.Input<dynamic>? authInfo,

  /// The application client type
  final pulumi.Input<dynamic>? clientType,

  /// The connection information consumed by applications, including secrets, connection strings.
  final pulumi.Input<ConfigurationInfo?>? configurationInfo,

  /// The name Linker resource.
  final pulumi.Input<String?>? linkerName,

  /// The network solution.
  final pulumi.Input<PublicNetworkSolution?>? publicNetworkSolution,

  /// The fully qualified Azure Resource manager identifier of the resource to be connected.
  required final pulumi.Input<String> resourceUri,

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
  pulumi.Output<LinkerArgsAuthInfoUnion?>? get authInfoValue =>
      switch (authInfo) {
        null => null,
        final input => pulumi.decodeUnionInput<LinkerArgsAuthInfoUnion?>(
          input,
          (value) =>
              value == null ? null : LinkerArgsAuthInfoUnion.fromValue(value),
        ),
      };

  /// Typed view of [targetService].
  pulumi.Output<LinkerArgsTargetServiceUnion?>? get targetServiceValue =>
      switch (targetService) {
        null => null,
        final input => pulumi.decodeUnionInput<LinkerArgsTargetServiceUnion?>(
          input,
          (value) => value == null
              ? null
              : LinkerArgsTargetServiceUnion.fromValue(value),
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
      'linkerName': ?linkerName,
      'publicNetworkSolution':
          ?pulumi.Input.mapOptionalInputValue<
            PublicNetworkSolution,
            Map<String, dynamic>
          >(publicNetworkSolution, (value) => value.toMap()),
      'resourceUri': resourceUri,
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
      authInfo: pulumi.decodeOptionalInput(map['authInfo'], (value) => value),
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        (value) => value,
      ),
      configurationInfo: pulumi.decodeOptionalObjectInput(
        map['configurationInfo'],
        ConfigurationInfo.fromMap,
      ),
      linkerName: pulumi.decodeOptionalInput(
        map['linkerName'],
        pulumi.decodeString,
      ),
      publicNetworkSolution: pulumi.decodeOptionalObjectInput(
        map['publicNetworkSolution'],
        PublicNetworkSolution.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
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
sealed class LinkerArgsAuthInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LinkerArgsAuthInfoUnion item => item,
    AccessKeyInfoBase item => LinkerArgsAuthInfoUnionAsAccessKeyInfoBase(item),
    EasyAuthMicrosoftEntraIDAuthInfo item =>
      LinkerArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(item),
    SecretAuthInfo item => LinkerArgsAuthInfoUnionAsSecretAuthInfo(item),
    ServicePrincipalCertificateAuthInfo item =>
      LinkerArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(item),
    ServicePrincipalSecretAuthInfo item =>
      LinkerArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(item),
    SystemAssignedIdentityAuthInfo item =>
      LinkerArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(item),
    UserAccountAuthInfo item => LinkerArgsAuthInfoUnionAsUserAccountAuthInfo(
      item,
    ),
    UserAssignedIdentityAuthInfo item =>
      LinkerArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(item),
    Map map => pulumi.decodeObject(map, LinkerArgsAuthInfoUnion.fromMap),
    _ => throw FormatException('Invalid LinkerArgsAuthInfoUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'accessKey' => LinkerArgsAuthInfoUnionAsAccessKeyInfoBase(
      AccessKeyInfoBase.fromMap(map),
    ),
    'easyAuthMicrosoftEntraID' =>
      LinkerArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
        EasyAuthMicrosoftEntraIDAuthInfo.fromMap(map),
      ),
    'secret' => LinkerArgsAuthInfoUnionAsSecretAuthInfo(
      SecretAuthInfo.fromMap(map),
    ),
    'servicePrincipalCertificate' =>
      LinkerArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
        ServicePrincipalCertificateAuthInfo.fromMap(map),
      ),
    'servicePrincipalSecret' =>
      LinkerArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(
        ServicePrincipalSecretAuthInfo.fromMap(map),
      ),
    'systemAssignedIdentity' =>
      LinkerArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
        SystemAssignedIdentityAuthInfo.fromMap(map),
      ),
    'userAccount' => LinkerArgsAuthInfoUnionAsUserAccountAuthInfo(
      UserAccountAuthInfo.fromMap(map),
    ),
    'userAssignedIdentity' =>
      LinkerArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(
        UserAssignedIdentityAuthInfo.fromMap(map),
      ),
    _ => throw FormatException('Unknown LinkerArgsAuthInfoUnion discriminator'),
  };
}

final class const LinkerArgsAuthInfoUnionAsAccessKeyInfoBase(
  final AccessKeyInfoBase value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'accessKey', ...value.toMap()};
}

final class const LinkerArgsAuthInfoUnionAsEasyAuthMicrosoftEntraIDAuthInfo(
  final EasyAuthMicrosoftEntraIDAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'easyAuthMicrosoftEntraID',
    ...value.toMap(),
  };
}

final class const LinkerArgsAuthInfoUnionAsSecretAuthInfo(
  final SecretAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'secret', ...value.toMap()};
}

final class const LinkerArgsAuthInfoUnionAsServicePrincipalCertificateAuthInfo(
  final ServicePrincipalCertificateAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalCertificate',
    ...value.toMap(),
  };
}

final class const LinkerArgsAuthInfoUnionAsServicePrincipalSecretAuthInfo(
  final ServicePrincipalSecretAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'servicePrincipalSecret',
    ...value.toMap(),
  };
}

final class const LinkerArgsAuthInfoUnionAsSystemAssignedIdentityAuthInfo(
  final SystemAssignedIdentityAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'systemAssignedIdentity',
    ...value.toMap(),
  };
}

final class const LinkerArgsAuthInfoUnionAsUserAccountAuthInfo(
  final UserAccountAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'userAccount', ...value.toMap()};
}

final class const LinkerArgsAuthInfoUnionAsUserAssignedIdentityAuthInfo(
  final UserAssignedIdentityAuthInfo value,
) extends LinkerArgsAuthInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'userAssignedIdentity',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class LinkerArgsTargetServiceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    LinkerArgsTargetServiceUnion item => item,
    AzureResource item => LinkerArgsTargetServiceUnionAsAzureResource(item),
    ConfluentBootstrapServer item =>
      LinkerArgsTargetServiceUnionAsConfluentBootstrapServer(item),
    ConfluentSchemaRegistry item =>
      LinkerArgsTargetServiceUnionAsConfluentSchemaRegistry(item),
    SelfHostedServer item => LinkerArgsTargetServiceUnionAsSelfHostedServer(
      item,
    ),
    Map map => pulumi.decodeObject(map, LinkerArgsTargetServiceUnion.fromMap),
    _ => throw FormatException('Invalid LinkerArgsTargetServiceUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureResource' => LinkerArgsTargetServiceUnionAsAzureResource(
      AzureResource.fromMap(map),
    ),
    'ConfluentBootstrapServer' =>
      LinkerArgsTargetServiceUnionAsConfluentBootstrapServer(
        ConfluentBootstrapServer.fromMap(map),
      ),
    'ConfluentSchemaRegistry' =>
      LinkerArgsTargetServiceUnionAsConfluentSchemaRegistry(
        ConfluentSchemaRegistry.fromMap(map),
      ),
    'SelfHostedServer' => LinkerArgsTargetServiceUnionAsSelfHostedServer(
      SelfHostedServer.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown LinkerArgsTargetServiceUnion discriminator',
    ),
  };
}

final class const LinkerArgsTargetServiceUnionAsAzureResource(
  final AzureResource value,
) extends LinkerArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'AzureResource', ...value.toMap()};
}

final class const LinkerArgsTargetServiceUnionAsConfluentBootstrapServer(
  final ConfluentBootstrapServer value,
) extends LinkerArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentBootstrapServer',
    ...value.toMap(),
  };
}

final class const LinkerArgsTargetServiceUnionAsConfluentSchemaRegistry(
  final ConfluentSchemaRegistry value,
) extends LinkerArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ConfluentSchemaRegistry',
    ...value.toMap(),
  };
}

final class const LinkerArgsTargetServiceUnionAsSelfHostedServer(
  final SelfHostedServer value,
) extends LinkerArgsTargetServiceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SelfHostedServer',
    ...value.toMap(),
  };
}
