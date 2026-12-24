// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ThreatIntelSet resources.
class const ThreatIntelSetState({
  /// Whether to start using the uploaded ThreatIntelSet.
  final pulumi.Input<bool?>? activate,

  /// ARN of the GuardDuty ThreatIntelSet.
  final pulumi.Input<String?>? arn,

  /// Detector ID of the GuardDuty.
  final pulumi.Input<String?>? detectorId,

  /// Format of the file that contains the ThreatIntelSet. Valid values: `TXT` | `STIX` | `OTX_CSV` | `ALIEN_VAULT` | `PROOF_POINT` | `FIRE_EYE`
  final pulumi.Input<String?>? format,

  /// URI of the file that contains the ThreatIntelSet.
  final pulumi.Input<String?>? location,

  /// Friendly name to identify the ThreatIntelSet.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the GuardDuty ThreatIntelSet.
  final pulumi.Input<String?>? threatIntelSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activate': ?activate,
      'arn': ?arn,
      'detectorId': ?detectorId,
      'format': ?format,
      'location': ?location,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'threatIntelSetId': ?threatIntelSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activate: pulumi.decodeOptionalInput(map['activate'], pulumi.decodeBool),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      detectorId: pulumi.decodeOptionalInput(
        map['detectorId'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelSetId: pulumi.decodeOptionalInput(
        map['threatIntelSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
