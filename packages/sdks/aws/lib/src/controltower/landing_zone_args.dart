// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_controltower_landing_zone_landing_zone_args_doc}
/// The set of arguments for LandingZone.
/// {@endtemplate}
/// {@macro pulumi_controltower_landing_zone_landing_zone_args_doc}
class const LandingZoneArgs({
  /// The manifest JSON file is a text file that describes your AWS resources. For examples, review [Launch your landing zone](https://docs.aws.amazon.com/controltower/latest/userguide/lz-api-launch).
  required final pulumi.Input<String> manifestJson,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies list of remediation actions to apply. Currently only supports the `INHERITANCE_DRIFT` value.
  final pulumi.Input<List<String>?>? remediationTypes,

  /// Tags to apply to the landing zone. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The landing zone version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manifestJson': manifestJson,
      'region': ?region,
      'remediationTypes': ?remediationTypes,
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manifestJson: pulumi.decodeInput(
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
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
