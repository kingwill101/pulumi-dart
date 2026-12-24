// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_condition_response.dart';
import 'serial_pipeline_response.dart';

/// Result data returned by getDeliveryPipeline.
class const GetDeliveryPipelineResult({
  /// User annotations. These attributes can only be set and used by the user, and not by Cloud Deploy.
  final Map<String, String>? annotations,

  /// Information around the state of the Delivery Pipeline.
  final PipelineConditionResponse? condition,

  /// Time at which the pipeline was created.
  final String? createTime,

  /// Description of the `DeliveryPipeline`. Max length is 255 characters.
  final String? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Labels are attributes that can be set and used by both the user and by Cloud Deploy. Labels must meet the following constraints: * Keys and values can contain only lowercase letters, numeric characters, underscores, and dashes. * All characters must use UTF-8 encoding, and international characters are allowed. * Keys must start with a lowercase letter or international character. * Each resource is limited to a maximum of 64 labels. Both keys and values are additionally constrained to be &lt;= 128 bytes.
  final Map<String, String>? labels,

  /// Optional. Name of the `DeliveryPipeline`. Format is `projects/{project}/locations/{location}/deliveryPipelines/a-z{0,62}`.
  final String? name,

  /// SerialPipeline defines a sequential set of stages for a `DeliveryPipeline`.
  final SerialPipelineResponse? serialPipeline,

  /// When suspended, no new releases or rollouts can be created, but in-progress ones will complete.
  final bool? suspended,

  /// Unique identifier of the `DeliveryPipeline`.
  final String? uid,

  /// Most recent time at which the pipeline was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'condition': ?condition?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'serialPipeline': ?serialPipeline?.toMap(),
      'suspended': ?suspended,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeNullableObject(
        map['condition'],
        PipelineConditionResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serialPipeline: pulumi.decodeNullableObject(
        map['serialPipeline'],
        SerialPipelineResponse.fromMap,
      ),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
