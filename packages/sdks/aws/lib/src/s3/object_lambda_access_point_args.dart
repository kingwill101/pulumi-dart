// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_lambda_access_point_configuration.dart';

/// {@template pulumi_s3_control_object_lambda_access_point_object_lambda_access_point_args_doc}
/// The set of arguments for ObjectLambdaAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_s3_control_object_lambda_access_point_object_lambda_access_point_args_doc}
class const ObjectLambdaAccessPointArgs({
  /// AWS account ID for the owner of the bucket for which you want to create an Object Lambda Access Point. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Configuration block containing details about the Object Lambda Access Point. See `configuration` Block below for more details.
  required final pulumi.Input<ObjectLambdaAccessPointConfiguration>
  configuration,

  /// Name for this Object Lambda Access Point.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'configuration':
          pulumi.Input.mapInputValue<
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
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        ObjectLambdaAccessPointConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
