// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_lifecycle_rule_abort_multipart_uploads_transition.dart';
import 'get_r2_bucket_lifecycle_rule_conditions.dart';
import 'get_r2_bucket_lifecycle_rule_delete_objects_transition.dart';
import 'get_r2_bucket_lifecycle_rule_storage_class_transition.dart';

class const GetR2BucketLifecycleRule({
  /// Transition to abort ongoing multipart uploads.
  required final pulumi.Input<
    GetR2BucketLifecycleRuleAbortMultipartUploadsTransition
  >
  abortMultipartUploadsTransition,

  /// Conditions that apply to all transitions of this rule.
  required final pulumi.Input<GetR2BucketLifecycleRuleConditions> conditions,

  /// Transition to delete objects.
  required final pulumi.Input<GetR2BucketLifecycleRuleDeleteObjectsTransition>
  deleteObjectsTransition,

  /// Whether or not this rule is in effect.
  required final pulumi.Input<bool> enabled,

  /// Unique identifier for this rule.
  required final pulumi.Input<String> id,

  /// Transitions to change the storage class of objects.
  required final pulumi.Input<
    List<GetR2BucketLifecycleRuleStorageClassTransition>
  >
  storageClassTransitions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortMultipartUploadsTransition':
          pulumi.Input.mapInputValue<
            GetR2BucketLifecycleRuleAbortMultipartUploadsTransition,
            Map<String, dynamic>
          >(abortMultipartUploadsTransition, (value) => value.toMap()),
      'conditions':
          pulumi.Input.mapInputValue<
            GetR2BucketLifecycleRuleConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'deleteObjectsTransition':
          pulumi.Input.mapInputValue<
            GetR2BucketLifecycleRuleDeleteObjectsTransition,
            Map<String, dynamic>
          >(deleteObjectsTransition, (value) => value.toMap()),
      'enabled': enabled,
      'id': id,
      'storageClassTransitions':
          pulumi.Input.mapInputValue<
            List<GetR2BucketLifecycleRuleStorageClassTransition>,
            List<Map<String, dynamic>>
          >(
            storageClassTransitions,
            (value) =>
                pulumi.Input.encodeList<
                  GetR2BucketLifecycleRuleStorageClassTransition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortMultipartUploadsTransition: pulumi.decodeObjectInput(
        map['abortMultipartUploadsTransition'],
        GetR2BucketLifecycleRuleAbortMultipartUploadsTransition.fromMap,
      ),
      conditions: pulumi.decodeObjectInput(
        map['conditions'],
        GetR2BucketLifecycleRuleConditions.fromMap,
      ),
      deleteObjectsTransition: pulumi.decodeObjectInput(
        map['deleteObjectsTransition'],
        GetR2BucketLifecycleRuleDeleteObjectsTransition.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      storageClassTransitions: pulumi.decodeInput(
        map['storageClassTransitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetR2BucketLifecycleRuleStorageClassTransition.fromMap,
        ),
      ),
    );
  }
}
