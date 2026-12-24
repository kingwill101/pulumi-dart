// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsSecretsManagerResourcePolicy
class const AwsSecretsManagerResourcePolicyPropertiesResponse({
  /// Property blockPublicPolicy
  final pulumi.Input<bool?>? blockPublicPolicy,

  /// Property id
  final pulumi.Input<String?>? id,

  /// Property resourcePolicy
  final pulumi.Input<dynamic>? resourcePolicy,

  /// Property secretId
  final pulumi.Input<String?>? secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockPublicPolicy': ?blockPublicPolicy,
      'id': ?id,
      'resourcePolicy': ?resourcePolicy,
      'secretId': ?secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockPublicPolicy: pulumi.decodeOptionalInput(
        map['blockPublicPolicy'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      resourcePolicy: pulumi.decodeOptionalInput(
        map['resourcePolicy'],
        (value) => value,
      ),
      secretId: pulumi.decodeOptionalInput(
        map['secretId'],
        pulumi.decodeString,
      ),
    );
  }
}
