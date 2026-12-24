// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_replication_configuration_rule_source_selection_criteria_sse_kms_encrypted_objects.dart';

class const BucketReplicationConfigurationRuleSourceSelectionCriteria({
  /// Match SSE-KMS encrypted objects. See `sseKmsEncryptedObjects` Block below for details. If specified, `replicaKmsKeyId` in `destination` must be specified as well.
  final pulumi.Input<
    BucketReplicationConfigurationRuleSourceSelectionCriteriaSseKmsEncryptedObjects?
  >?
  sseKmsEncryptedObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sseKmsEncryptedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            BucketReplicationConfigurationRuleSourceSelectionCriteriaSseKmsEncryptedObjects,
            Map<String, dynamic>
          >(sseKmsEncryptedObjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sseKmsEncryptedObjects: pulumi.decodeOptionalObjectInput(
        map['sseKmsEncryptedObjects'],
        BucketReplicationConfigurationRuleSourceSelectionCriteriaSseKmsEncryptedObjects
            .fromMap,
      ),
    );
  }
}
