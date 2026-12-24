// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAlias.
class const GetAliasResult({
  /// ARN identifying the Lambda function alias.
  final String? arn,

  /// Description of the alias.
  final String? description,
  final String? functionName,

  /// Lambda function version which the alias uses.
  final String? functionVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN to be used for invoking Lambda Function from API Gateway - to be used in `aws.apigateway.Integration`'s `uri`.
  final String? invokeArn,
  final String? name,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'functionName': ?functionName,
      'functionVersion': ?functionVersion,
      'id': ?id,
      'invokeArn': ?invokeArn,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionVersion: pulumi.decodeOptional(
        map['functionVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      invokeArn: pulumi.decodeOptional(map['invokeArn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
