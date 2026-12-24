// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kx_volume_nas1_configuration.dart';

/// {@template pulumi_finspace_kx_volume_kx_volume_args_doc}
/// The set of arguments for KxVolume.
/// {@endtemplate}
/// {@macro pulumi_finspace_kx_volume_kx_volume_args_doc}
class const KxVolumeArgs({
  /// Identifier of the AWS Availability Zone IDs.
  required final pulumi.Input<List<String>> availabilityZones,

  /// Number of availability zones you want to assign per volume. Currently, FinSpace only supports `SINGLE` for volumes, which assigns one availability zone per volume.
  required final pulumi.Input<String> azMode,

  /// Description of the volume.
  final pulumi.Input<String?>? description,

  /// Unique identifier for the kdb environment, whose clusters can attach to the volume.
  required final pulumi.Input<String> environmentId,

  /// Unique name for the volume that you want to create.
  final pulumi.Input<String?>? name,

  /// Configuration for the Network attached storage (`NAS_1`) file system volume. This parameter is required when `volumeType` is `NAS_1`. See `nas1Configuration` Block below.
  final pulumi.Input<List<KxVolumeNas1Configuration>?>? nas1Configurations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value pairs to label the volume. You can add up to 50 tags to a volume.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of file system volume. Currently, FinSpace only supports the `NAS_1` volume type. When you select the `NAS_1` volume type, you must also provide `nas1Configuration`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': availabilityZones,
      'azMode': azMode,
      'description': ?description,
      'environmentId': environmentId,
      'name': ?name,
      'nas1Configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<KxVolumeNas1Configuration>,
            List<Map<String, dynamic>>
          >(
            nas1Configurations,
            (value) =>
                pulumi.Input.encodeList<
                  KxVolumeNas1Configuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azMode: pulumi.decodeInput(map['azMode'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nas1Configurations: pulumi.decodeOptionalInput(
        map['nas1Configurations'],
        (value) =>
            pulumi.decodeObjectList(value, KxVolumeNas1Configuration.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
