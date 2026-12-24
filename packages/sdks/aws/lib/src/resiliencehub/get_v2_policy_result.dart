// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_v2_policy_availability_slo.dart';
import 'get_v2_policy_data_recovery.dart';
import 'get_v2_policy_multi_az.dart';
import 'get_v2_policy_multi_region.dart';

/// Result data returned by getV2Policy.
class const GetV2PolicyResult({
  final String? arn,

  /// Availability SLO configuration. See `availabilitySlo` Block below.
  final List<GetV2PolicyAvailabilitySlo>? availabilitySlos,

  /// Data recovery configuration. See `dataRecovery` Block below.
  final List<GetV2PolicyDataRecovery>? dataRecoveries,

  /// Description of the policy.
  final String? description,

  /// KMS key ARN.
  final String? kmsKeyId,

  /// Multi-AZ disaster recovery configuration. See `multiAz` Block below.
  final List<GetV2PolicyMultiAz>? multiAzs,

  /// Multi-region disaster recovery configuration. See `multiRegion` Block below.
  final List<GetV2PolicyMultiRegion>? multiRegions,

  /// Name of the policy.
  final String? name,
  final String? region,

  /// Whether the policy is shared with other member accounts of the organization.
  final bool? sharingEnabled,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilitySlos': ?switch (availabilitySlos) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetV2PolicyAvailabilitySlo,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataRecoveries': ?switch (dataRecoveries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetV2PolicyDataRecovery,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'multiAzs': ?switch (multiAzs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetV2PolicyMultiAz, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'multiRegions': ?switch (multiRegions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetV2PolicyMultiRegion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'region': ?region,
      'sharingEnabled': ?sharingEnabled,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilitySlos: pulumi.decodeOptional(
        map['availabilitySlos'],
        (value) =>
            pulumi.decodeObjectList(value, GetV2PolicyAvailabilitySlo.fromMap),
      ),
      dataRecoveries: pulumi.decodeOptional(
        map['dataRecoveries'],
        (value) =>
            pulumi.decodeObjectList(value, GetV2PolicyDataRecovery.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      multiAzs: pulumi.decodeOptional(
        map['multiAzs'],
        (value) => pulumi.decodeObjectList(value, GetV2PolicyMultiAz.fromMap),
      ),
      multiRegions: pulumi.decodeOptional(
        map['multiRegions'],
        (value) =>
            pulumi.decodeObjectList(value, GetV2PolicyMultiRegion.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sharingEnabled: pulumi.decodeOptional(
        map['sharingEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
