// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'landing_zone_drift_status.dart';

/// Input properties used for looking up and filtering LandingZone resources.
class const LandingZoneState({
  /// The ARN of the landing zone.
  final pulumi.Input<String?>? arn,

  /// The drift status summary of the landing zone.
  final pulumi.Input<List<LandingZoneDriftStatus>?>? driftStatuses,

  /// The latest available version of the landing zone.
  final pulumi.Input<String?>? latestAvailableVersion,

  /// The manifest JSON file is a text file that describes your AWS resources. For examples, review [Launch your landing zone](https://docs.aws.amazon.com/controltower/latest/userguide/lz-api-launch).
  final pulumi.Input<String?>? manifestJson,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies list of remediation actions to apply. Currently only supports the `INHERITANCE_DRIFT` value.
  final pulumi.Input<List<String>?>? remediationTypes,

  /// Tags to apply to the landing zone. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the landing zone, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The landing zone version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'driftStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LandingZoneDriftStatus>,
            List<Map<String, dynamic>>
          >(
            driftStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  LandingZoneDriftStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'latestAvailableVersion': ?latestAvailableVersion,
      'manifestJson': ?manifestJson,
      'region': ?region,
      'remediationTypes': ?remediationTypes,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      driftStatuses: pulumi.decodeOptionalInput(
        map['driftStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, LandingZoneDriftStatus.fromMap),
      ),
      latestAvailableVersion: pulumi.decodeOptionalInput(
        map['latestAvailableVersion'],
        pulumi.decodeString,
      ),
      manifestJson: pulumi.decodeOptionalInput(
        map['manifestJson'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remediationTypes: pulumi.decodeOptionalInput(
        map['remediationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
