import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_file_share_protection_policy.dart';
import 'azure_iaa_svmprotection_policy.dart';
import 'azure_sql_protection_policy.dart';
import 'azure_vm_workload_protection_policy.dart';
import 'generic_protection_policy.dart';
import 'mab_protection_policy.dart';

/// {@template pulumi_recoveryservices_protection_policy_args_doc}
/// The set of arguments for ProtectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_protection_policy_args_doc}
class const ProtectionPolicyArgs({
  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Backup policy to be created.
  final pulumi.Input<String?>? policyName,

  /// ProtectionPolicyResource properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ProtectionPolicyArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ProtectionPolicyArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : ProtectionPolicyArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'location': ?location,
      'policyName': ?policyName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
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

/// Typed variants selected by the 'backupManagementType' wire property.
sealed class ProtectionPolicyArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProtectionPolicyArgsPropertiesUnion item => item,
    AzureIaaSVMProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsAzureIaaSVMProtectionPolicy(item),
    AzureSqlProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsAzureSqlProtectionPolicy(item),
    AzureFileShareProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsAzureFileShareProtectionPolicy(item),
    AzureVmWorkloadProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsAzureVmWorkloadProtectionPolicy(
        item,
      ),
    GenericProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsGenericProtectionPolicy(item),
    MabProtectionPolicy item =>
      ProtectionPolicyArgsPropertiesUnionAsMabProtectionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      ProtectionPolicyArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProtectionPolicyArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['backupManagementType']) {
        'AzureIaasVM' =>
          ProtectionPolicyArgsPropertiesUnionAsAzureIaaSVMProtectionPolicy(
            AzureIaaSVMProtectionPolicy.fromMap(map),
          ),
        'AzureSql' =>
          ProtectionPolicyArgsPropertiesUnionAsAzureSqlProtectionPolicy(
            AzureSqlProtectionPolicy.fromMap(map),
          ),
        'AzureStorage' =>
          ProtectionPolicyArgsPropertiesUnionAsAzureFileShareProtectionPolicy(
            AzureFileShareProtectionPolicy.fromMap(map),
          ),
        'AzureWorkload' =>
          ProtectionPolicyArgsPropertiesUnionAsAzureVmWorkloadProtectionPolicy(
            AzureVmWorkloadProtectionPolicy.fromMap(map),
          ),
        'GenericProtectionPolicy' =>
          ProtectionPolicyArgsPropertiesUnionAsGenericProtectionPolicy(
            GenericProtectionPolicy.fromMap(map),
          ),
        'MAB' => ProtectionPolicyArgsPropertiesUnionAsMabProtectionPolicy(
          MabProtectionPolicy.fromMap(map),
        ),
        _ => throw FormatException(
          'Unknown ProtectionPolicyArgsPropertiesUnion discriminator',
        ),
      };
}

final class const ProtectionPolicyArgsPropertiesUnionAsAzureIaaSVMProtectionPolicy(
  final AzureIaaSVMProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureIaasVM',
    ...value.toMap(),
  };
}

final class const ProtectionPolicyArgsPropertiesUnionAsAzureSqlProtectionPolicy(
  final AzureSqlProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureSql',
    ...value.toMap(),
  };
}

final class const ProtectionPolicyArgsPropertiesUnionAsAzureFileShareProtectionPolicy(
  final AzureFileShareProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureStorage',
    ...value.toMap(),
  };
}

final class const ProtectionPolicyArgsPropertiesUnionAsAzureVmWorkloadProtectionPolicy(
  final AzureVmWorkloadProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'AzureWorkload',
    ...value.toMap(),
  };
}

final class const ProtectionPolicyArgsPropertiesUnionAsGenericProtectionPolicy(
  final GenericProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'GenericProtectionPolicy',
    ...value.toMap(),
  };
}

final class const ProtectionPolicyArgsPropertiesUnionAsMabProtectionPolicy(
  final MabProtectionPolicy value,
) extends ProtectionPolicyArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'backupManagementType': 'MAB',
    ...value.toMap(),
  };
}
