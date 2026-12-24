// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_bucket_cors_configuration_cors_rule.dart';

/// Input properties used for looking up and filtering SpacesBucketCorsConfiguration resources.
class const SpacesBucketCorsConfigurationState({
  /// The name of the bucket to which to apply the CORS configuration.
  final pulumi.Input<String?>? bucket,

  /// Set of origins and methods (cross-origin access that you want to allow). See below. You can configure up to 100 rules.
  final pulumi.Input<List<SpacesBucketCorsConfigurationCorsRule>?>? corsRules,

  /// The region where the bucket resides.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpacesBucketCorsConfigurationCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  SpacesBucketCorsConfigurationCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SpacesBucketCorsConfigurationCorsRule.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
