// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_http_config_authorization_config_aws_iam_config.dart';

class const DataSourceHttpConfigAuthorizationConfig({
  /// Authorization type that the HTTP endpoint requires. Default values is `AWS_IAM`.
  final pulumi.Input<String?>? authorizationType,

  /// Identity and Access Management (IAM) settings. See `awsIamConfig` Block for details.
  final pulumi.Input<DataSourceHttpConfigAuthorizationConfigAwsIamConfig?>?
  awsIamConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': ?authorizationType,
      'awsIamConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceHttpConfigAuthorizationConfigAwsIamConfig,
            Map<String, dynamic>
          >(awsIamConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      awsIamConfig: pulumi.decodeOptionalObjectInput(
        map['awsIamConfig'],
        DataSourceHttpConfigAuthorizationConfigAwsIamConfig.fromMap,
      ),
    );
  }
}
