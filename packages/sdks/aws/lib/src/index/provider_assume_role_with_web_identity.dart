// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderAssumeRoleWithWebIdentity({
  /// The duration, between 15 minutes and 12 hours, of the role session. Valid time units are ns, us (or µs), ms, s, h, or m.
  final pulumi.Input<String?>? duration,

  /// IAM Policy JSON describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<String?>? policy,

  /// Amazon Resource Names (ARNs) of IAM Policies describing further restricting permissions for the IAM Role being assumed.
  final pulumi.Input<List<String>?>? policyArns,

  /// Amazon Resource Name (ARN) of an IAM Role to assume prior to making API calls.
  final pulumi.Input<String?>? roleArn,

  /// An identifier for the assumed role session.
  final pulumi.Input<String?>? sessionName,
  final pulumi.Input<String?>? webIdentityToken,
  final pulumi.Input<String?>? webIdentityTokenFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'policy': ?policy,
      'policyArns': ?policyArns,
      'roleArn': ?roleArn,
      'sessionName': ?sessionName,
      'webIdentityToken': ?webIdentityToken,
      'webIdentityTokenFile': ?webIdentityTokenFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      policyArns: pulumi.decodeOptionalInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      sessionName: pulumi.decodeOptionalInput(
        map['sessionName'],
        pulumi.decodeString,
      ),
      webIdentityToken: pulumi.decodeOptionalInput(
        map['webIdentityToken'],
        pulumi.decodeString,
      ),
      webIdentityTokenFile: pulumi.decodeOptionalInput(
        map['webIdentityTokenFile'],
        pulumi.decodeString,
      ),
    );
  }
}
