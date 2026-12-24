// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_disaster_recovery_config_args_doc}
/// The set of arguments for DisasterRecoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_eventhub_disaster_recovery_config_args_doc}
class const DisasterRecoveryConfigArgs({
  /// The Disaster Recovery configuration name
  final pulumi.Input<String?>? alias,

  /// Alternate name specified when alias and namespace names are same.
  final pulumi.Input<String?>? alternateName,

  /// The Namespace name
  required final pulumi.Input<String> namespaceName,

  /// ARM Id of the Primary/Secondary eventhub namespace name, which is part of GEO DR pairing
  final pulumi.Input<String?>? partnerNamespace,

  /// Name of the resource group within the azure subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'alternateName': ?alternateName,
      'namespaceName': namespaceName,
      'partnerNamespace': ?partnerNamespace,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      alternateName: pulumi.decodeOptionalInput(
        map['alternateName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partnerNamespace: pulumi.decodeOptionalInput(
        map['partnerNamespace'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
