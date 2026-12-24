// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_condition_response.dart';
import 'serial_pipeline_response.dart';

/// A `DeliveryPipeline` resource in the Cloud Deploy API. A `DeliveryPipeline` defines a pipeline through which a Skaffold configuration can progress.
class const DeliveryPipelineResponse({
  /// User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy.
  required final pulumi.Input<Map<String, String>> annotations,

  /// Information around the state of the Delivery Pipeline.
  required final pulumi.Input<PipelineConditionResponse> condition,

  /// Time at which the pipeline was created.
  required final pulumi.Input<String> createTime,

  /// Description of the `DeliveryPipeline`. Max length is 255 characters.
  required final pulumi.Input<String> description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  required final pulumi.Input<String> etag,

  /// Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  required final pulumi.Input<Map<String, String>> labels,

  /// Optional. Name of the `DeliveryPipeline`. Format is `projects/{project}/locations/{location}/deliveryPipelines/a-z{0,62}`.
  required final pulumi.Input<String> name,

  /// SerialPipeline defines a sequential set of stages for a `DeliveryPipeline`.
  required final pulumi.Input<SerialPipelineResponse> serialPipeline,

  /// When suspended, no new releases or rollouts can be created, but in-progress ones will complete.
  required final pulumi.Input<bool> suspended,

  /// Unique identifier of the `DeliveryPipeline`.
  required final pulumi.Input<String> uid,

  /// Most recent time at which the pipeline was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'condition':
          pulumi.Input.mapInputValue<
            PipelineConditionResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'createTime': createTime,
      'description': description,
      'etag': etag,
      'labels': labels,
      'name': name,
      'serialPipeline':
          pulumi.Input.mapInputValue<
            SerialPipelineResponse,
            Map<String, dynamic>
          >(serialPipeline, (value) => value.toMap()),
      'suspended': suspended,
      'uid': uid,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        PipelineConditionResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serialPipeline: pulumi.decodeObjectInput(
        map['serialPipeline'],
        SerialPipelineResponse.fromMap,
      ),
      suspended: pulumi.decodeInput(map['suspended'], pulumi.decodeBool),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
