// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_lambda_access_point_configuration.dart';

/// Input properties used for looking up and filtering ObjectLambdaAccessPoint resources.
class const ObjectLambdaAccessPointState({
  /// AWS account ID for the owner of the bucket for which you want to create an Object Lambda Access Point. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Alias for the S3 Object Lambda Access Point.
  final pulumi.Input<String?>? alias,

  /// ARN of the Object Lambda Access Point.
  final pulumi.Input<String?>? arn,

  /// Configuration block containing details about the Object Lambda Access Point. See `configuration` Block below for more details.
  final pulumi.Input<ObjectLambdaAccessPointConfiguration?>? configuration,

  /// Name for this Object Lambda Access Point.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'alias': ?alias,
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectLambdaAccessPointConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ObjectLambdaAccessPointConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
