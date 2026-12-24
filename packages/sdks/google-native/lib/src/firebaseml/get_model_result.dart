// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_state_response.dart';
import 'operation_response.dart';
import 'tf_lite_model_response.dart';

/// Result data returned by getModel.
class const GetModelResult({
  /// Lists operation ids associated with this model whose status is NOT done.
  final List<OperationResponse>? activeOperations,

  /// Timestamp when this model was created in Firebase ML.
  final String? createTime,

  /// The name of the model to create. The name can be up to 32 characters long and can consist only of ASCII Latin letters A-Z and a-z, underscores(_) and ASCII digits 0-9. It must start with a letter.
  final String? displayName,

  /// See RFC7232 https://tools.ietf.org/html/rfc7232#section-2.3
  final String? etag,

  /// The model_hash will change if a new file is available for download.
  final String? modelHash,

  /// The resource name of the Model. Model names have the form `projects/{project_id}/models/{model_id}` The name is ignored when creating a model.
  final String? name,

  /// State common to all model types. Includes publishing and validation information.
  final ModelStateResponse? state,

  /// User defined tags which can be used to group/filter models during listing
  final List<String>? tags,

  /// A TFLite Model
  final TfLiteModelResponse? tfliteModel,

  /// Timestamp when this model was updated in Firebase ML.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeOperations': ?switch (activeOperations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OperationResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'modelHash': ?modelHash,
      'name': ?name,
      'state': ?state?.toMap(),
      'tags': ?tags,
      'tfliteModel': ?tfliteModel?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeOperations: pulumi.decodeOptional(
        map['activeOperations'],
        (value) => pulumi.decodeObjectList(value, OperationResponse.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      modelHash: pulumi.decodeOptional(map['modelHash'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        ModelStateResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tfliteModel: pulumi.decodeNullableObject(
        map['tfliteModel'],
        TfLiteModelResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
