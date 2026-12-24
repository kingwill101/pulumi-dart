// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_lifecycle_rule_item_response.dart';

/// The bucket's lifecycle configuration. See lifecycle management for more information.
class const BucketLifecycleResponse({
  /// A lifecycle management rule, which is made of an action to take and the condition(s) under which the action will be taken.
  required final pulumi.Input<List<BucketLifecycleRuleItemResponse>> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rule':
          pulumi.Input.mapInputValue<
            List<BucketLifecycleRuleItemResponse>,
            List<Map<String, dynamic>>
          >(
            rule,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleRuleItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rule: pulumi.decodeInput(
        map['rule'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketLifecycleRuleItemResponse.fromMap,
        ),
      ),
    );
  }
}
