// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedClusterBinaryAuthorization({
  /// Configure Binary Authorization evaluation mode.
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
