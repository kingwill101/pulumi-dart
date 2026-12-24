// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInvocation.
class const GetInvocationResult({
  final String? functionName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? input,
  final String? qualifier,
  final String? region,

  /// String result of the Lambda function invocation.
  final String? result,
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': ?functionName,
      'id': ?id,
      'input': ?input,
      'qualifier': ?qualifier,
      'region': ?region,
      'result': ?result,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeOptional(
        map['functionName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      input: pulumi.decodeOptional(map['input'], pulumi.decodeString),
      qualifier: pulumi.decodeOptional(map['qualifier'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      result: pulumi.decodeOptional(map['result'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
