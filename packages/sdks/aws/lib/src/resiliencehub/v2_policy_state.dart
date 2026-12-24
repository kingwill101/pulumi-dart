// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_availability_slo.dart';
import 'v2_policy_data_recovery.dart';
import 'v2_policy_multi_az.dart';
import 'v2_policy_multi_region.dart';

/// Input properties used for looking up and filtering V2Policy resources.
class const V2PolicyState({
  /// ARN of the policy.
  final pulumi.Input<String?>? arn,

  /// Availability SLO configuration. See `availabilitySlo` Block below.
  final pulumi.Input<V2PolicyAvailabilitySlo?>? availabilitySlo,

  /// Data recovery configuration. See `dataRecovery` Block below.
  final pulumi.Input<V2PolicyDataRecovery?>? dataRecovery,

  /// Description of the policy.
  final pulumi.Input<String?>? description,

  /// KMS key ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Multi-AZ disaster recovery configuration. See `multiAz` Block below.
  final pulumi.Input<V2PolicyMultiAz?>? multiAz,

  /// Multi-region disaster recovery configuration. See `multiRegion` Block below.
  final pulumi.Input<V2PolicyMultiRegion?>? multiRegion,

  /// Name of the policy. Changing this value requires creating a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the policy is shared with other member accounts of the organization. Only applicable if the policy owner is a management account or delegated administrator. Defaults to `false`.
  final pulumi.Input<bool?>? sharingEnabled,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilitySlo':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyAvailabilitySlo,
            Map<String, dynamic>
          >(availabilitySlo, (value) => value.toMap()),
      'dataRecovery':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyDataRecovery,
            Map<String, dynamic>
          >(dataRecovery, (value) => value.toMap()),
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'multiAz':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyMultiAz,
            Map<String, dynamic>
          >(multiAz, (value) => value.toMap()),
      'multiRegion':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyMultiRegion,
            Map<String, dynamic>
          >(multiRegion, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'sharingEnabled': ?sharingEnabled,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilitySlo: pulumi.decodeOptionalObjectInput(
        map['availabilitySlo'],
        V2PolicyAvailabilitySlo.fromMap,
      ),
      dataRecovery: pulumi.decodeOptionalObjectInput(
        map['dataRecovery'],
        V2PolicyDataRecovery.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      multiAz: pulumi.decodeOptionalObjectInput(
        map['multiAz'],
        V2PolicyMultiAz.fromMap,
      ),
      multiRegion: pulumi.decodeOptionalObjectInput(
        map['multiRegion'],
        V2PolicyMultiRegion.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharingEnabled: pulumi.decodeOptionalInput(
        map['sharingEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
