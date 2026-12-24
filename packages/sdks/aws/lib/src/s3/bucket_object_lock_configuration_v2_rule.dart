// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_object_lock_configuration_v2_rule_default_retention.dart';

class const BucketObjectLockConfigurationV2Rule({
  /// Configuration block for specifying the default Object Lock retention settings for new objects placed in the specified bucket. See below.
  required final pulumi.Input<
    BucketObjectLockConfigurationV2RuleDefaultRetention
  >
  defaultRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRetention':
          pulumi.Input.mapInputValue<
            BucketObjectLockConfigurationV2RuleDefaultRetention,
            Map<String, dynamic>
          >(defaultRetention, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRetention: pulumi.decodeObjectInput(
        map['defaultRetention'],
        BucketObjectLockConfigurationV2RuleDefaultRetention.fromMap,
      ),
    );
  }
}
