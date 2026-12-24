// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_state.dart';
import 'tf_lite_model.dart';

/// {@template pulumi_firebaseml_v1beta2_model_args_doc}
/// The set of arguments for Model.
/// {@endtemplate}
/// {@macro pulumi_firebaseml_v1beta2_model_args_doc}
class const ModelArgs({
  /// The name of the model to create. The name can be up to 32 characters long and can consist only of ASCII Latin letters A-Z and a-z, underscores(_) and ASCII digits 0-9. It must start with a letter.
  required final pulumi.Input<String> displayName,

  /// The resource name of the Model. Model names have the form `projects/{project_id}/models/{model_id}` The name is ignored when creating a model.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// State common to all model types. Includes publishing and validation information.
  final pulumi.Input<ModelState?>? state,

  /// User defined tags which can be used to group/filter models during listing
  final pulumi.Input<List<String>?>? tags,

  /// A TFLite Model
  final pulumi.Input<TfLiteModel?>? tfliteModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'name': ?name,
      'project': ?project,
      'state':
          ?pulumi.Input.mapOptionalInputValue<ModelState, Map<String, dynamic>>(
            state,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'tfliteModel':
          ?pulumi.Input.mapOptionalInputValue<
            TfLiteModel,
            Map<String, dynamic>
          >(tfliteModel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptionalObjectInput(map['state'], ModelState.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tfliteModel: pulumi.decodeOptionalObjectInput(
        map['tfliteModel'],
        TfLiteModel.fromMap,
      ),
    );
  }
}
