// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesAmazonKinesisConnectionProperties({
  /// Access key ID to access the Amazon Kinesis.
  final pulumi.Input<String?>? accessKeyId,

  /// The name of the AWS region.
  /// If not provided, Goldengate will default to 'us-west-1'.
  final pulumi.Input<String?>? awsRegion,

  /// The endpoint URL of the Amazon Kinesis service.
  /// e.g.: 'https://kinesis.us-east-1.amazonaws.com'
  /// If not provided, Goldengate will default to
  /// 'https://kinesis..amazonaws.com'.
  final pulumi.Input<String?>? endpoint,

  /// Secret access key to access the Amazon Kinesis.
  final pulumi.Input<String?>? secretAccessKeySecret,

  /// The technology type of AmazonKinesisConnection.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'awsRegion': ?awsRegion,
      'endpoint': ?endpoint,
      'secretAccessKeySecret': ?secretAccessKeySecret,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      secretAccessKeySecret: pulumi.decodeOptionalInput(
        map['secretAccessKeySecret'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
