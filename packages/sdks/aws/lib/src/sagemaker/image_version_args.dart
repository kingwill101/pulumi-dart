// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sagemaker_image_version_image_version_args_doc}
/// The set of arguments for ImageVersion.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_image_version_image_version_args_doc}
class const ImageVersionArgs({
  /// A list of aliases for the image version.
  final pulumi.Input<List<String>?>? aliases,

  /// The registry path of the container image on which this image version is based.
  required final pulumi.Input<String> baseImage,

  /// Indicates Horovod compatibility.
  final pulumi.Input<bool?>? horovod,

  /// The name of the image. Must be unique to your account.
  required final pulumi.Input<String> imageName,

  /// Indicates SageMaker AI job type compatibility. Valid values are: `TRAINING`, `INFERENCE`, and `NOTEBOOK_KERNEL`.
  final pulumi.Input<String?>? jobType,

  /// The machine learning framework vended in the image version.
  final pulumi.Input<String?>? mlFramework,

  /// Indicates CPU or GPU compatibility. Valid values are: `CPU` and `GPU`.
  final pulumi.Input<String?>? processor,

  /// The supported programming language and its version.
  final pulumi.Input<String?>? programmingLang,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The maintainer description of the image version.
  final pulumi.Input<String?>? releaseNotes,

  /// The stability of the image version, specified by the maintainer. Valid values are: `NOT_PROVIDED`, `STABLE`, `TO_BE_ARCHIVED`, and `ARCHIVED`.
  final pulumi.Input<String?>? vendorGuidance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'baseImage': baseImage,
      'horovod': ?horovod,
      'imageName': imageName,
      'jobType': ?jobType,
      'mlFramework': ?mlFramework,
      'processor': ?processor,
      'programmingLang': ?programmingLang,
      'region': ?region,
      'releaseNotes': ?releaseNotes,
      'vendorGuidance': ?vendorGuidance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseImage: pulumi.decodeInput(map['baseImage'], pulumi.decodeString),
      horovod: pulumi.decodeOptionalInput(map['horovod'], pulumi.decodeBool),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      jobType: pulumi.decodeOptionalInput(map['jobType'], pulumi.decodeString),
      mlFramework: pulumi.decodeOptionalInput(
        map['mlFramework'],
        pulumi.decodeString,
      ),
      processor: pulumi.decodeOptionalInput(
        map['processor'],
        pulumi.decodeString,
      ),
      programmingLang: pulumi.decodeOptionalInput(
        map['programmingLang'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseNotes: pulumi.decodeOptionalInput(
        map['releaseNotes'],
        pulumi.decodeString,
      ),
      vendorGuidance: pulumi.decodeOptionalInput(
        map['vendorGuidance'],
        pulumi.decodeString,
      ),
    );
  }
}
