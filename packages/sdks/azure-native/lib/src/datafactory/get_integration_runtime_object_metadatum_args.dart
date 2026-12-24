// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_integration_runtime_object_metadatum_args_doc}
/// Arguments for getIntegrationRuntimeObjectMetadatum.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_integration_runtime_object_metadatum_args_doc}
class const GetIntegrationRuntimeObjectMetadatumArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The integration runtime name.
  required final pulumi.Input<String> integrationRuntimeName,

  /// Metadata path.
  final pulumi.Input<String?>? metadataPath,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'integrationRuntimeName': integrationRuntimeName,
      'metadataPath': ?metadataPath,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      integrationRuntimeName: pulumi.decodeInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      metadataPath: pulumi.decodeOptionalInput(
        map['metadataPath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
