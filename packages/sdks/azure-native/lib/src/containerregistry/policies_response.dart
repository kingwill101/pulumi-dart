// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_adauthentication_as_arm_policy_response.dart';
import 'export_policy_response.dart';
import 'quarantine_policy_response.dart';
import 'retention_policy_response.dart';
import 'soft_delete_policy_response.dart';
import 'trust_policy_response.dart';

/// The policies for a container registry.
class const PoliciesResponse({
  /// The policy for using ARM audience token for a container registry.
  final pulumi.Input<AzureADAuthenticationAsArmPolicyResponse?>?
  azureADAuthenticationAsArmPolicy,

  /// The export policy for a container registry.
  final pulumi.Input<ExportPolicyResponse?>? exportPolicy,

  /// The quarantine policy for a container registry.
  final pulumi.Input<QuarantinePolicyResponse?>? quarantinePolicy,

  /// The retention policy for a container registry.
  final pulumi.Input<RetentionPolicyResponse?>? retentionPolicy,

  /// The soft delete policy for a container registry.
  final pulumi.Input<SoftDeletePolicyResponse?>? softDeletePolicy,

  /// The content trust policy for a container registry.
  final pulumi.Input<TrustPolicyResponse?>? trustPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureADAuthenticationAsArmPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AzureADAuthenticationAsArmPolicyResponse,
            Map<String, dynamic>
          >(azureADAuthenticationAsArmPolicy, (value) => value.toMap()),
      'exportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ExportPolicyResponse,
            Map<String, dynamic>
          >(exportPolicy, (value) => value.toMap()),
      'quarantinePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            QuarantinePolicyResponse,
            Map<String, dynamic>
          >(quarantinePolicy, (value) => value.toMap()),
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicyResponse,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'softDeletePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SoftDeletePolicyResponse,
            Map<String, dynamic>
          >(softDeletePolicy, (value) => value.toMap()),
      'trustPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            TrustPolicyResponse,
            Map<String, dynamic>
          >(trustPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureADAuthenticationAsArmPolicy: pulumi.decodeOptionalObjectInput(
        map['azureADAuthenticationAsArmPolicy'],
        AzureADAuthenticationAsArmPolicyResponse.fromMap,
      ),
      exportPolicy: pulumi.decodeOptionalObjectInput(
        map['exportPolicy'],
        ExportPolicyResponse.fromMap,
      ),
      quarantinePolicy: pulumi.decodeOptionalObjectInput(
        map['quarantinePolicy'],
        QuarantinePolicyResponse.fromMap,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        RetentionPolicyResponse.fromMap,
      ),
      softDeletePolicy: pulumi.decodeOptionalObjectInput(
        map['softDeletePolicy'],
        SoftDeletePolicyResponse.fromMap,
      ),
      trustPolicy: pulumi.decodeOptionalObjectInput(
        map['trustPolicy'],
        TrustPolicyResponse.fromMap,
      ),
    );
  }
}
