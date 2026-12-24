import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EstablishedMultiRegionAccessPointPolicy
class const EstablishedMultiRegionAccessPointPolicyResponse({
  /// &lt;p&gt;The details of the last established policy.&lt;/p&gt;
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
