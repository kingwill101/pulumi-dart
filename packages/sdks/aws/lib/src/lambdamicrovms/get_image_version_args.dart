// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambdamicrovms_get_image_version_get_image_version_args_doc}
/// Arguments for getImageVersion.
/// {@endtemplate}
/// {@macro pulumi_lambdamicrovms_get_image_version_get_image_version_args_doc}
class const GetImageVersionArgs({
  /// ARN or ID of the MicroVM image.
  required final pulumi.Input<String> imageIdentifier,

  /// Version of the MicroVM image.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> imageVersion,

  /// Region where this data source will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageIdentifier': imageIdentifier,
      'imageVersion': imageVersion,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageIdentifier: pulumi.decodeInput(
        map['imageIdentifier'],
        pulumi.decodeString,
      ),
      imageVersion: pulumi.decodeInput(
        map['imageVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
