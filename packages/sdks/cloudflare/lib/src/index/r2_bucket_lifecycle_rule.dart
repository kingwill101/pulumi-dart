// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_lifecycle_rule_abort_multipart_uploads_transition.dart';
import 'r2_bucket_lifecycle_rule_conditions.dart';
import 'r2_bucket_lifecycle_rule_delete_objects_transition.dart';
import 'r2_bucket_lifecycle_rule_storage_class_transition.dart';

class const R2BucketLifecycleRule({
  /// Transition to abort ongoing multipart uploads.
  final pulumi.Input<R2BucketLifecycleRuleAbortMultipartUploadsTransition?>?
  abortMultipartUploadsTransition,

  /// Conditions that apply to all transitions of this rule.
  required final pulumi.Input<R2BucketLifecycleRuleConditions> conditions,

  /// Transition to delete objects.
  final pulumi.Input<R2BucketLifecycleRuleDeleteObjectsTransition?>?
  deleteObjectsTransition,

  /// Whether or not this rule is in effect.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for this rule.
  required final pulumi.Input<String> id,

  /// Transitions to change the storage class of objects.
  final pulumi.Input<List<R2BucketLifecycleRuleStorageClassTransition>?>?
  storageClassTransitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortMultipartUploadsTransition':
          ?pulumi.Input.mapOptionalInputValue<
            R2BucketLifecycleRuleAbortMultipartUploadsTransition,
            Map<String, dynamic>
          >(abortMultipartUploadsTransition, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            R2BucketLifecycleRuleConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'deleteObjectsTransition':
          ?pulumi.Input.mapOptionalInputValue<
            R2BucketLifecycleRuleDeleteObjectsTransition,
            Map<String, dynamic>
          >(deleteObjectsTransition, (value) => value.toMap()),
      'enabled': enabled,
      'id': id,
      'storageClassTransitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<R2BucketLifecycleRuleStorageClassTransition>,
            List<Map<String, dynamic>>
          >(
            storageClassTransitions,
            (value) =>
                pulumi.Input.encodeList<
                  R2BucketLifecycleRuleStorageClassTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortMultipartUploadsTransition: pulumi.decodeOptionalObjectInput(
        map['abortMultipartUploadsTransition'],
        R2BucketLifecycleRuleAbortMultipartUploadsTransition.fromMap,
      ),
      conditions: pulumi.decodeObjectInput(
        map['conditions'],
        R2BucketLifecycleRuleConditions.fromMap,
      ),
      deleteObjectsTransition: pulumi.decodeOptionalObjectInput(
        map['deleteObjectsTransition'],
        R2BucketLifecycleRuleDeleteObjectsTransition.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      storageClassTransitions: pulumi.decodeOptionalInput(
        map['storageClassTransitions'],
        (value) => pulumi.decodeObjectList(
          value,
          R2BucketLifecycleRuleStorageClassTransition.fromMap,
        ),
      ),
    );
  }
}
