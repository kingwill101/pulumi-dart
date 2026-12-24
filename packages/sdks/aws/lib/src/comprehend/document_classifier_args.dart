// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_classifier_input_data_config.dart';
import 'document_classifier_output_data_config.dart';
import 'document_classifier_vpc_config.dart';

/// {@template pulumi_comprehend_document_classifier_document_classifier_args_doc}
/// The set of arguments for DocumentClassifier.
/// {@endtemplate}
/// {@macro pulumi_comprehend_document_classifier_document_classifier_args_doc}
class const DocumentClassifierArgs({
  /// The ARN for an IAM Role which allows Comprehend to read the training and testing data.
  required final pulumi.Input<String> dataAccessRoleArn,

  /// Configuration for the training and testing data.
  /// See the `inputDataConfig` Configuration Block section below.
  required final pulumi.Input<DocumentClassifierInputDataConfig>
  inputDataConfig,

  /// Two-letter language code for the language.
  /// One of `en`, `es`, `fr`, `it`, `de`, or `pt`.
  required final pulumi.Input<String> languageCode,

  /// The document classification mode.
  /// One of `MULTI_CLASS` or `MULTI_LABEL`.
  /// `MULTI_CLASS` is also known as "Single Label" in the AWS Console.
  final pulumi.Input<String?>? mode,

  /// KMS Key used to encrypt trained Document Classifiers.
  /// Can be a KMS Key ID or a KMS Key ARN.
  final pulumi.Input<String?>? modelKmsKeyId,

  /// Name for the Document Classifier.
  /// Has a maximum length of 63 characters.
  /// Can contain upper- and lower-case letters, numbers, and hyphen (`-`).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Configuration for the output results of training.
  /// See the `outputDataConfig` Configuration Block section below.
  final pulumi.Input<DocumentClassifierOutputDataConfig?>? outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` Configuration Block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name for the version of the Document Classifier.
  /// Each version must have a unique name within the Document Classifier.
  /// If omitted, the provider will assign a random, unique version name.
  /// If explicitly set to `""`, no version name will be set.
  /// Has a maximum length of 63 characters.
  /// Can contain upper- and lower-case letters, numbers, and hyphen (`-`).
  /// Conflicts with `versionNamePrefix`.
  final pulumi.Input<String?>? versionName,

  /// Creates a unique version name beginning with the specified prefix.
  /// Has a maximum length of 37 characters.
  /// Can contain upper- and lower-case letters, numbers, and hyphen (`-`).
  /// Conflicts with `versionName`.
  final pulumi.Input<String?>? versionNamePrefix,

  /// KMS Key used to encrypt storage volumes during job processing.
  /// Can be a KMS Key ID or a KMS Key ARN.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// Configuration parameters for VPC to contain Document Classifier resources.
  /// See the `vpcConfig` Configuration Block section below.
  final pulumi.Input<DocumentClassifierVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAccessRoleArn': dataAccessRoleArn,
      'inputDataConfig':
          pulumi.Input.mapInputValue<
            DocumentClassifierInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'languageCode': languageCode,
      'mode': ?mode,
      'modelKmsKeyId': ?modelKmsKeyId,
      'name': ?name,
      'outputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentClassifierOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'versionName': ?versionName,
      'versionNamePrefix': ?versionNamePrefix,
      'volumeKmsKeyId': ?volumeKmsKeyId,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentClassifierVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAccessRoleArn: pulumi.decodeInput(
        map['dataAccessRoleArn'],
        pulumi.decodeString,
      ),
      inputDataConfig: pulumi.decodeObjectInput(
        map['inputDataConfig'],
        DocumentClassifierInputDataConfig.fromMap,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      modelKmsKeyId: pulumi.decodeOptionalInput(
        map['modelKmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputDataConfig: pulumi.decodeOptionalObjectInput(
        map['outputDataConfig'],
        DocumentClassifierOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
      versionNamePrefix: pulumi.decodeOptionalInput(
        map['versionNamePrefix'],
        pulumi.decodeString,
      ),
      volumeKmsKeyId: pulumi.decodeOptionalInput(
        map['volumeKmsKeyId'],
        pulumi.decodeString,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        DocumentClassifierVpcConfig.fromMap,
      ),
    );
  }
}
