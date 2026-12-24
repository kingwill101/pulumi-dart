// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalClusterBinaryAuthorization({
  /// Mode of operation for binauthz policy evaluation. If unspecified,
  /// defaults to DISABLED.
  /// Possible values are: `DISABLED`, `PROJECT_SINGLETON_POLICY_ENFORCE`.
  final pulumi.Input<String?>? evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'evaluationMode': ?evaluationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeOptionalInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
