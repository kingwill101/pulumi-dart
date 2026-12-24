// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_export_configuration_s3_destination.dart';

/// {@template pulumi_macie2_classification_export_configuration_classification_export_configuration_args_doc}
/// The set of arguments for ClassificationExportConfiguration.
/// {@endtemplate}
/// {@macro pulumi_macie2_classification_export_configuration_classification_export_configuration_args_doc}
class const ClassificationExportConfigurationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for a S3 Destination. Defined below
  required final pulumi.Input<ClassificationExportConfigurationS3Destination>
  s3Destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      's3Destination':
          pulumi.Input.mapInputValue<
            ClassificationExportConfigurationS3Destination,
            Map<String, dynamic>
          >(s3Destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Destination: pulumi.decodeObjectInput(
        map['s3Destination'],
        ClassificationExportConfigurationS3Destination.fromMap,
      ),
    );
  }
}
