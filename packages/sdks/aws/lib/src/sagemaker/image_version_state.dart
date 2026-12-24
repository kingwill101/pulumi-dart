// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ImageVersion resources.
class const ImageVersionState({
  /// A list of aliases for the image version.
  final pulumi.Input<List<String>?>? aliases,

  /// ARN assigned by AWS to this Image Version.
  final pulumi.Input<String?>? arn,

  /// The registry path of the container image on which this image version is based.
  final pulumi.Input<String?>? baseImage,

  /// The registry path of the container image that contains this image version.
  final pulumi.Input<String?>? containerImage,

  /// Indicates Horovod compatibility.
  final pulumi.Input<bool?>? horovod,
  final pulumi.Input<String?>? imageArn,

  /// The name of the image. Must be unique to your account.
  final pulumi.Input<String?>? imageName,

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

  /// The version of the image. If not specified, the latest version is described.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'arn': ?arn,
      'baseImage': ?baseImage,
      'containerImage': ?containerImage,
      'horovod': ?horovod,
      'imageArn': ?imageArn,
      'imageName': ?imageName,
      'jobType': ?jobType,
      'mlFramework': ?mlFramework,
      'processor': ?processor,
      'programmingLang': ?programmingLang,
      'region': ?region,
      'releaseNotes': ?releaseNotes,
      'vendorGuidance': ?vendorGuidance,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baseImage: pulumi.decodeOptionalInput(
        map['baseImage'],
        pulumi.decodeString,
      ),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      horovod: pulumi.decodeOptionalInput(map['horovod'], pulumi.decodeBool),
      imageArn: pulumi.decodeOptionalInput(
        map['imageArn'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
