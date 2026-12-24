// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_by_info.dart';
import 'source_creation_data.dart';

/// {@template pulumi_elasticsan_volume_args_doc}
/// The set of arguments for Volume.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_volume_args_doc}
class const VolumeArgs({
  /// State of the operation on the resource.
  final pulumi.Input<SourceCreationData?>? creationData,

  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// Parent resource information.
  final pulumi.Input<ManagedByInfo?>? managedBy,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Volume size.
  required final pulumi.Input<double> sizeGiB,

  /// The name of the VolumeGroup.
  required final pulumi.Input<String> volumeGroupName,

  /// The name of the Volume.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationData':
          ?pulumi.Input.mapOptionalInputValue<
            SourceCreationData,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
      'elasticSanName': elasticSanName,
      'managedBy':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedByInfo,
            Map<String, dynamic>
          >(managedBy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sizeGiB': sizeGiB,
      'volumeGroupName': volumeGroupName,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationData: pulumi.decodeOptionalObjectInput(
        map['creationData'],
        SourceCreationData.fromMap,
      ),
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalObjectInput(
        map['managedBy'],
        ManagedByInfo.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sizeGiB: pulumi.decodeInput(map['sizeGiB'], pulumi.decodeNumber),
      volumeGroupName: pulumi.decodeInput(
        map['volumeGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
