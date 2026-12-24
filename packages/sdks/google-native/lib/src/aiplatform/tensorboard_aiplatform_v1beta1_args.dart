// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_encryption_spec.dart';

/// {@template pulumi_aiplatform_v1beta1_tensorboard_aiplatform_v1beta1_args_doc}
/// The set of arguments for Tensorboard.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_tensorboard_aiplatform_v1beta1_args_doc}
class const TensorboardAiplatformV1beta1Args({
  /// Description of this Tensorboard.
  final pulumi.Input<String?>? description,

  /// User provided name of this Tensorboard.
  required final pulumi.Input<String> displayName,

  /// Customer-managed encryption key spec for a Tensorboard. If set, this Tensorboard and all sub-resources of this Tensorboard will be secured by this key.
  final pulumi.Input<GoogleCloudAiplatformV1beta1EncryptionSpec?>?
  encryptionSpec,

  /// Used to perform a consistent read-modify-write updates. If not set, a blind "overwrite" update happens.
  final pulumi.Input<String?>? etag,

  /// Used to indicate if the TensorBoard instance is the default one. Each project & region can have at most one default TensorBoard instance. Creation of a default TensorBoard instance and updating an existing TensorBoard instance to be default will mark all other TensorBoard instances (if any) as non default.
  final pulumi.Input<bool?>? isDefault,

  /// The labels with user-defined metadata to organize your Tensorboards. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one Tensorboard (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with "aiplatform.googleapis.com/" and are immutable.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1EncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'etag': ?etag,
      'isDefault': ?isDefault,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        GoogleCloudAiplatformV1beta1EncryptionSpec.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
