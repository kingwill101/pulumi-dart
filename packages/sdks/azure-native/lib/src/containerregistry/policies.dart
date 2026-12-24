// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_adauthentication_as_arm_policy.dart';
import 'export_policy.dart';
import 'quarantine_policy.dart';
import 'retention_policy.dart';
import 'soft_delete_policy.dart';
import 'trust_policy.dart';

/// The policies for a container registry.
class const Policies({
  /// The policy for using ARM audience token for a container registry.
  final pulumi.Input<AzureADAuthenticationAsArmPolicy?>?
  azureADAuthenticationAsArmPolicy,

  /// The export policy for a container registry.
  final pulumi.Input<ExportPolicy?>? exportPolicy,

  /// The quarantine policy for a container registry.
  final pulumi.Input<QuarantinePolicy?>? quarantinePolicy,

  /// The retention policy for a container registry.
  final pulumi.Input<RetentionPolicy?>? retentionPolicy,

  /// The soft delete policy for a container registry.
  final pulumi.Input<SoftDeletePolicy?>? softDeletePolicy,

  /// The content trust policy for a container registry.
  final pulumi.Input<TrustPolicy?>? trustPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureADAuthenticationAsArmPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AzureADAuthenticationAsArmPolicy,
            Map<String, dynamic>
          >(azureADAuthenticationAsArmPolicy, (value) => value.toMap()),
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ExportPolicy,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'quarantinePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            QuarantinePolicy,
            Map<String, dynamic>
          >(quarantinePolicy, (value) => value.toMap()),
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'softDeletePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeletePolicy,
            Map<String, dynamic>
          >(softDeletePolicy, (value) => value.toMap()),
      'trustPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TrustPolicy,
            Map<String, dynamic>
          >(trustPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureADAuthenticationAsArmPolicy: pulumi.decodeOptionalObjectInput(
        map['azureADAuthenticationAsArmPolicy'],
        AzureADAuthenticationAsArmPolicy.fromMap,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        ExportPolicy.fromMap,
      ),
      quarantinePolicy: pulumi.decodeOptionalObjectInput(
        map['quarantinePolicy'],
        QuarantinePolicy.fromMap,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        RetentionPolicy.fromMap,
      ),
      softDeletePolicy: pulumi.decodeOptionalObjectInput(
        map['softDeletePolicy'],
        SoftDeletePolicy.fromMap,
      ),
      trustPolicy: pulumi.decodeOptionalObjectInput(
        map['trustPolicy'],
        TrustPolicy.fromMap,
      ),
    );
  }
}
