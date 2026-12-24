// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AWS configuration for Deployments OIDC. Pulumi ESC is the recommended way to supply cloud credentials to Pulumi Deployments. See [Supplying Cloud Credentials to Pulumi Deployments](https://www.pulumi.com/docs/deployments/guides/cloud-credentials/).
class const AWSOIDCConfiguration({
  /// Duration of the assume-role session in “XhYmZs” format
  final pulumi.Input<String?>? duration,

  /// Optional set of IAM policy ARNs that further restrict the assume-role session
  final pulumi.Input<List<String>?>? policyARNs,

  /// The ARN of the role to assume using the OIDC token.
  required final pulumi.Input<String> roleARN,

  /// The name of the assume-role session.
  required final pulumi.Input<String> sessionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'policyARNs': ?policyARNs,
      'roleARN': roleARN,
      'sessionName': sessionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      policyARNs: pulumi.decodeOptionalInput(
        map['policyARNs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleARN: pulumi.decodeInput(map['roleARN'], pulumi.decodeString),
      sessionName: pulumi.decodeInput(map['sessionName'], pulumi.decodeString),
    );
  }
}
