// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spaces_bucket_cors_configuration_cors_rule.dart';

/// {@template pulumi_index_spaces_bucket_cors_configuration_spaces_bucket_cors_configuration_args_doc}
/// The set of arguments for SpacesBucketCorsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_index_spaces_bucket_cors_configuration_spaces_bucket_cors_configuration_args_doc}
class const SpacesBucketCorsConfigurationArgs({
  /// The name of the bucket to which to apply the CORS configuration.
  required final pulumi.Input<String> bucket,

  /// Set of origins and methods (cross-origin access that you want to allow). See below. You can configure up to 100 rules.
  required final pulumi.Input<List<SpacesBucketCorsConfigurationCorsRule>>
  corsRules,

  /// The region where the bucket resides.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'corsRules':
          pulumi.Input.mapInputValue<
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
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      corsRules: pulumi.decodeInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SpacesBucketCorsConfigurationCorsRule.fromMap,
        ),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
