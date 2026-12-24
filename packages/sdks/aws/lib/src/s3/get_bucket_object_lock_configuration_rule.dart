// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_object_lock_configuration_rule_default_retention.dart';

class const GetBucketObjectLockConfigurationRule({
  /// Default object lock retention settings for new objects placed in the bucket. See Default Retention below.
  required final pulumi.Input<
    List<GetBucketObjectLockConfigurationRuleDefaultRetention>
  >
  defaultRetentions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRetentions':
          pulumi.Input.mapInputValue<
            List<GetBucketObjectLockConfigurationRuleDefaultRetention>,
            List<Map<String, dynamic>>
          >(
            defaultRetentions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBucketObjectLockConfigurationRuleDefaultRetention,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRetentions: pulumi.decodeInput(
        map['defaultRetentions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketObjectLockConfigurationRuleDefaultRetention.fromMap,
        ),
      ),
    );
  }
}
