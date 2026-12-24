import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_template_file_validator_response.dart';
import 'image_template_power_shell_validator_response.dart';
import 'image_template_shell_validator_response.dart';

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

  /// Typed view of [inVMValidations].
  pulumi.Output<
    List<ImageTemplatePropertiesResponseValidateInVMValidationsUnion>?
  >?
  get inVMValidationsValue =>
      inVMValidations?.toOutput().apply<
        List<ImageTemplatePropertiesResponseValidateInVMValidationsUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<ImageTemplatePropertiesResponseValidateInVMValidationsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    ImageTemplatePropertiesResponseValidateInVMValidationsUnion
                  >(
                    items,
                    ImageTemplatePropertiesResponseValidateInVMValidationsUnion
                        .fromValue,
                  ),
            ),
      );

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

/// Typed variants selected by the 'type' wire property.
sealed class ImageTemplatePropertiesResponseValidateInVMValidationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ImageTemplatePropertiesResponseValidateInVMValidationsUnion item => item,
    ImageTemplateFileValidatorResponse item =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateFileValidatorResponse(
        item,
      ),
    ImageTemplatePowerShellValidatorResponse item =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplatePowerShellValidatorResponse(
        item,
      ),
    ImageTemplateShellValidatorResponse item =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateShellValidatorResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ImageTemplatePropertiesResponseValidateInVMValidationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ImageTemplatePropertiesResponseValidateInVMValidationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'File' =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateFileValidatorResponse(
        ImageTemplateFileValidatorResponse.fromMap(map),
      ),
    'PowerShell' =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplatePowerShellValidatorResponse(
        ImageTemplatePowerShellValidatorResponse.fromMap(map),
      ),
    'Shell' =>
      ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateShellValidatorResponse(
        ImageTemplateShellValidatorResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ImageTemplatePropertiesResponseValidateInVMValidationsUnion discriminator',
    ),
  };
}

final class const ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateFileValidatorResponse(
  final ImageTemplateFileValidatorResponse value,
) extends ImageTemplatePropertiesResponseValidateInVMValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'File', ...value.toMap()};
}

final class const ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplatePowerShellValidatorResponse(
  final ImageTemplatePowerShellValidatorResponse value,
) extends ImageTemplatePropertiesResponseValidateInVMValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'PowerShell', ...value.toMap()};
}

final class const ImageTemplatePropertiesResponseValidateInVMValidationsUnionAsImageTemplateShellValidatorResponse(
  final ImageTemplateShellValidatorResponse value,
) extends ImageTemplatePropertiesResponseValidateInVMValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Shell', ...value.toMap()};
}
