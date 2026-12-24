// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the Reachability Analysis Run properties.
class const ReachabilityAnalysisRunProperties({
  final pulumi.Input<String?>? description,

  /// Id of the intent resource to run analysis on.
  required final pulumi.Input<String> intentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'intentId': intentId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      intentId: pulumi.decodeInput(map['intentId'], pulumi.decodeString),
    );
  }
}
