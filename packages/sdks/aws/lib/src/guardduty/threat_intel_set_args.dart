// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_guardduty_threat_intel_set_threat_intel_set_args_doc}
/// The set of arguments for ThreatIntelSet.
/// {@endtemplate}
/// {@macro pulumi_guardduty_threat_intel_set_threat_intel_set_args_doc}
class const ThreatIntelSetArgs({
  /// Whether to start using the uploaded ThreatIntelSet.
  required final pulumi.Input<bool> activate,

  /// Detector ID of the GuardDuty.
  required final pulumi.Input<String> detectorId,

  /// Format of the file that contains the ThreatIntelSet. Valid values: `TXT` | `STIX` | `OTX_CSV` | `ALIEN_VAULT` | `PROOF_POINT` | `FIRE_EYE`
  required final pulumi.Input<String> format,

  /// URI of the file that contains the ThreatIntelSet.
  required final pulumi.Input<String> location,

  /// Friendly name to identify the ThreatIntelSet.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activate': activate,
      'detectorId': detectorId,
      'format': format,
      'location': location,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activate: pulumi.decodeInput(map['activate'], pulumi.decodeBool),
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
