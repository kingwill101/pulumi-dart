// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Ingestion resources.
class const IngestionState({
  /// ARN of the Ingestion.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// ID of the dataset used in the ingestion.
  final pulumi.Input<String?>? dataSetId,

  /// ID for the ingestion.
  final pulumi.Input<String?>? ingestionId,

  /// Ingestion status.
  final pulumi.Input<String?>? ingestionStatus,

  /// Type of ingestion to be created. Valid values are `INCREMENTAL_REFRESH` and `FULL_REFRESH`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? ingestionType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'dataSetId': ?dataSetId,
      'ingestionId': ?ingestionId,
      'ingestionStatus': ?ingestionStatus,
      'ingestionType': ?ingestionType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeOptionalInput(
        map['dataSetId'],
        pulumi.decodeString,
      ),
      ingestionId: pulumi.decodeOptionalInput(
        map['ingestionId'],
        pulumi.decodeString,
      ),
      ingestionStatus: pulumi.decodeOptionalInput(
        map['ingestionStatus'],
        pulumi.decodeString,
      ),
      ingestionType: pulumi.decodeOptionalInput(
        map['ingestionType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
