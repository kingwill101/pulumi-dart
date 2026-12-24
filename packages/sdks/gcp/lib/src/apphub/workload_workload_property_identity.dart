// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadWorkloadPropertyIdentity({
  /// (Output)
  /// The principal of the identity.
  final pulumi.Input<String?>? principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principal': ?principal};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principal: pulumi.decodeOptionalInput(
        map['principal'],
        pulumi.decodeString,
      ),
    );
  }
}
