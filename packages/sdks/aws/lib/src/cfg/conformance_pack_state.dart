// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conformance_pack_input_parameter.dart';

/// Input properties used for looking up and filtering ConformancePack resources.
class const ConformancePackState({
  /// ARN of the conformance pack.
  final pulumi.Input<String?>? arn,

  /// Amazon S3 bucket where AWS Config stores conformance pack templates. Maximum length of 63.
  final pulumi.Input<String?>? deliveryS3Bucket,

  /// The prefix for the Amazon S3 bucket. Maximum length of 1024.
  final pulumi.Input<String?>? deliveryS3KeyPrefix,

  /// Set of configuration blocks describing input parameters passed to the conformance pack template. Documented below. When configured, the parameters must also be included in the `templateBody` or in the template stored in Amazon S3 if using `templateS3Uri`.
  final pulumi.Input<List<ConformancePackInputParameter>?>? inputParameters,

  /// The name of the conformance pack. Must begin with a letter and contain from 1 to 256 alphanumeric characters and hyphens.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A string containing full conformance pack template body. Maximum length of 51200. Drift detection is not possible with this argument.
  final pulumi.Input<String?>? templateBody,

  /// Location of file, e.g., `s3://bucketname/prefix`, containing the template body. The URI must point to the conformance pack template that is located in an Amazon S3 bucket in the same region as the conformance pack. Maximum length of 1024. Drift detection is not possible with this argument.
  ///
  /// &gt; **Note:** If both `templateBody` and `templateS3Uri` are specified, AWS Config uses the `templateS3Uri` and ignores the `templateBody`.
  final pulumi.Input<String?>? templateS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deliveryS3Bucket': ?deliveryS3Bucket,
      'deliveryS3KeyPrefix': ?deliveryS3KeyPrefix,
      'inputParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConformancePackInputParameter>,
            List<Map<String, dynamic>>
          >(
            inputParameters,
            (value) =>
                pulumi.Input.encodeList<
                  ConformancePackInputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'templateBody': ?templateBody,
      'templateS3Uri': ?templateS3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deliveryS3Bucket: pulumi.decodeOptionalInput(
        map['deliveryS3Bucket'],
        pulumi.decodeString,
      ),
      deliveryS3KeyPrefix: pulumi.decodeOptionalInput(
        map['deliveryS3KeyPrefix'],
        pulumi.decodeString,
      ),
      inputParameters: pulumi.decodeOptionalInput(
        map['inputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          ConformancePackInputParameter.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      templateS3Uri: pulumi.decodeOptionalInput(
        map['templateS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
