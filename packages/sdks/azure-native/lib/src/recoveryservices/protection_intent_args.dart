import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_recovery_service_vault_protection_intent.dart';
import 'azure_resource_protection_intent.dart';
import 'azure_workload_auto_protection_intent.dart';
import 'azure_workload_container_auto_protection_intent.dart';
import 'azure_workload_sqlauto_protection_intent.dart';

/// {@template pulumi_recoveryservices_protection_intent_args_doc}
/// The set of arguments for ProtectionIntent.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_protection_intent_args_doc}
class const ProtectionIntentArgs({
  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Fabric name associated with the backup item.
  required final pulumi.Input<String> fabricName,

  /// Intent object name.
  final pulumi.Input<String?>? intentObjectName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// ProtectionIntentResource properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ProtectionIntentArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ProtectionIntentArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ProtectionIntentArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'fabricName': fabricName,
      'intentObjectName': ?intentObjectName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      intentObjectName: pulumi.decodeOptionalInput(
        map['intentObjectName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'protectionIntentItemType' wire property.
sealed class ProtectionIntentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectionIntentArgsPropertiesUnion item => item,
    AzureResourceProtectionIntent item =>
      ProtectionIntentArgsPropertiesUnionAsAzureResourceProtectionIntent(item),
    AzureWorkloadAutoProtectionIntent item =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadAutoProtectionIntent(
        item,
      ),
    AzureWorkloadContainerAutoProtectionIntent item =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntent(
        item,
      ),
    AzureWorkloadSQLAutoProtectionIntent item =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntent(
        item,
      ),
    AzureRecoveryServiceVaultProtectionIntent item =>
      ProtectionIntentArgsPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntent(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ProtectionIntentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectionIntentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['protectionIntentItemType']) {
    'AzureResourceItem' =>
      ProtectionIntentArgsPropertiesUnionAsAzureResourceProtectionIntent(
        AzureResourceProtectionIntent.fromMap(map),
      ),
    'AzureWorkloadAutoProtectionIntent' =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadAutoProtectionIntent(
        AzureWorkloadAutoProtectionIntent.fromMap(map),
      ),
    'AzureWorkloadContainerAutoProtectionIntent' =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntent(
        AzureWorkloadContainerAutoProtectionIntent.fromMap(map),
      ),
    'AzureWorkloadSQLAutoProtectionIntent' =>
      ProtectionIntentArgsPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntent(
        AzureWorkloadSQLAutoProtectionIntent.fromMap(map),
      ),
    'RecoveryServiceVaultItem' =>
      ProtectionIntentArgsPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntent(
        AzureRecoveryServiceVaultProtectionIntent.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProtectionIntentArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ProtectionIntentArgsPropertiesUnionAsAzureResourceProtectionIntent(
  final AzureResourceProtectionIntent value,
) extends ProtectionIntentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureResourceItem',
    ...value.toMap(),
  };
}

final class const ProtectionIntentArgsPropertiesUnionAsAzureWorkloadAutoProtectionIntent(
  final AzureWorkloadAutoProtectionIntent value,
) extends ProtectionIntentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const ProtectionIntentArgsPropertiesUnionAsAzureWorkloadContainerAutoProtectionIntent(
  final AzureWorkloadContainerAutoProtectionIntent value,
) extends ProtectionIntentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadContainerAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const ProtectionIntentArgsPropertiesUnionAsAzureWorkloadSQLAutoProtectionIntent(
  final AzureWorkloadSQLAutoProtectionIntent value,
) extends ProtectionIntentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'AzureWorkloadSQLAutoProtectionIntent',
    ...value.toMap(),
  };
}

final class const ProtectionIntentArgsPropertiesUnionAsAzureRecoveryServiceVaultProtectionIntent(
  final AzureRecoveryServiceVaultProtectionIntent value,
) extends ProtectionIntentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'protectionIntentItemType': 'RecoveryServiceVaultItem',
    ...value.toMap(),
  };
}
