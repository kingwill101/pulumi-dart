// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_assembly_args_doc}
/// Arguments for getIntegrationAccountAssembly.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_assembly_args_doc}
class const GetIntegrationAccountAssemblyArgs({
  /// The assembly artifact name.
  required final pulumi.Input<String> assemblyArtifactName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyArtifactName': assemblyArtifactName,
      'integrationAccountName': integrationAccountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyArtifactName: pulumi.decodeInput(
        map['assemblyArtifactName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
