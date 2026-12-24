// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options and list of validations to be performed on the resulting image.
class ImageTemplatePropertiesResponseValidate {
  /// If validation fails and this field is set to false, output image(s) will not be distributed. This is the default behavior. If validation fails and this field is set to true, output image(s) will still be distributed. Please use this option with caution as it may result in bad images being distributed for use. In either case (true or false), the end to end image run will be reported as having failed in case of a validation failure. [Note: This field has no effect if validation succeeds.]
  final pulumi.Input<bool?>? continueDistributeOnFailure;

  /// List of validations to be performed.
  final pulumi.Input<List<dynamic>?>? inVMValidations;

  /// If this field is set to true, the image specified in the 'source' section will directly be validated. No separate build will be run to generate and then validate a customized image.
  final pulumi.Input<bool?>? sourceValidationOnly;

  /// Creates a new [ImageTemplatePropertiesResponseValidate].
  /// [continueDistributeOnFailure] If validation fails and this field is set to false, output image(s) will not be distributed. This is the default behavior. If validation fails and this field is set to true, output image(s) will still be distributed. Please use this option with caution as it may result in bad images being distributed for use. In either case (true or false), the end to end image run will be reported as having failed in case of a validation failure. [Note: This field has no effect if validation succeeds.]
  /// [inVMValidations] List of validations to be performed.
  /// [sourceValidationOnly] If this field is set to true, the image specified in the 'source' section will directly be validated. No separate build will be run to generate and then validate a customized image.
  new({
    pulumi.Input<bool?>? continueDistributeOnFailure,
    this.inVMValidations,
    pulumi.Input<bool?>? sourceValidationOnly,
  }) : continueDistributeOnFailure =
           continueDistributeOnFailure ?? pulumi.Input.fromValue(false),
       sourceValidationOnly =
           sourceValidationOnly ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continueDistributeOnFailure': ?continueDistributeOnFailure,
      'inVMValidations': ?inVMValidations,
      'sourceValidationOnly': ?sourceValidationOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continueDistributeOnFailure: pulumi.decodeOptionalInput(
        map['continueDistributeOnFailure'],
        pulumi.decodeBool,
      ),
      inVMValidations: pulumi.decodeOptionalInput(
        map['inVMValidations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      sourceValidationOnly: pulumi.decodeOptionalInput(
        map['sourceValidationOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
