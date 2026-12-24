import 'package:pulumi/pulumi.dart' as pulumi;

/// The CSPM monitoring for github offering
class const CspmMonitorGithubOffering({
  /// The type of the security offering.
  /// Expected value is 'CspmMonitorGithub'.
  required final pulumi.Input<String> offeringType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offeringType': offeringType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offeringType: pulumi.decodeInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
    );
  }
}
