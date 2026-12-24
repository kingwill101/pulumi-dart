import 'package:pulumi/pulumi.dart' as pulumi;

/// When you use an AWS account identifier as the principal in a policy, the permissions in the policy statement can be granted to all identities contained in that account. This includes IAM users and roles in that account.
class const AWSPrincipal({
  /// AWS account identifier or ARN.
  required final pulumi.Input<dynamic> aWS,
}) {
  /// Typed view of [aWS].
  pulumi.Output<pulumi.Union<String, List<String>>> get aWSValue =>
      aWS.toOutput().apply<pulumi.Union<String, List<String>>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for aWS'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'AWS': aWS};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(aWS: pulumi.decodeInput(map['AWS'], (value) => value));
  }
}
