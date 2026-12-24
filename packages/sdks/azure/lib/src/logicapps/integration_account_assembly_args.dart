// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logicapps_integration_account_assembly_integration_account_assembly_args_doc}
/// The set of arguments for IntegrationAccountAssembly.
/// {@endtemplate}
/// {@macro pulumi_logicapps_integration_account_assembly_integration_account_assembly_args_doc}
class const IntegrationAccountAssemblyArgs({
  /// The name of the Logic App Integration Account Assembly.
  required final pulumi.Input<String> assemblyName,

  /// The version of the Logic App Integration Account Assembly. Defaults to `0.0.0.0`.
  final pulumi.Input<String?>? assemblyVersion,

  /// The content of the Logic App Integration Account Assembly.
  final pulumi.Input<String?>? content,

  /// The content link URI of the Logic App Integration Account Assembly.
  final pulumi.Input<String?>? contentLinkUri,

  /// The name of the Logic App Integration Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> integrationAccountName,

  /// The metadata of the Logic App Integration Account Assembly.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name which should be used for this Logic App Integration Account Assembly Artifact. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Logic App Integration Account Assembly Artifact should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyName': assemblyName,
      'assemblyVersion': ?assemblyVersion,
      'content': ?content,
      'contentLinkUri': ?contentLinkUri,
      'integrationAccountName': integrationAccountName,
      'metadata': ?metadata,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyName: pulumi.decodeInput(
        map['assemblyName'],
        pulumi.decodeString,
      ),
      assemblyVersion: pulumi.decodeOptionalInput(
        map['assemblyVersion'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentLinkUri: pulumi.decodeOptionalInput(
        map['contentLinkUri'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
