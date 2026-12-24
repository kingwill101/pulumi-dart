// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_provider_parameters_azure_file.dart';

/// {@template pulumi_servicefabricmesh_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_volume_args_doc}
class const VolumeArgs({
  /// This type describes a volume provided by an Azure Files file share.
  final pulumi.Input<VolumeProviderParametersAzureFile?>? azureFileParameters,

  /// User readable description of the volume.
  final pulumi.Input<String?>? description,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Provider of the volume.
  required final pulumi.Input<dynamic> provider,

  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The identity of the volume.
  final pulumi.Input<String?>? volumeResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFileParameters':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeProviderParametersAzureFile,
            Map<String, dynamic>
          >(azureFileParameters, (value) => value.toMap()),
      'description': ?description,
      'location': ?location,
      'provider': provider,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'volumeResourceName': ?volumeResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFileParameters: pulumi.decodeOptionalObjectInput(
        map['azureFileParameters'],
        VolumeProviderParametersAzureFile.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeInput(map['provider'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      volumeResourceName: pulumi.decodeOptionalInput(
        map['volumeResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
