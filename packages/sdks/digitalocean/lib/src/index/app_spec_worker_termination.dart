// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecWorkerTermination({
  /// The number of seconds to wait between sending a TERM signal to a container and issuing a KILL which causes immediate shutdown. Default: 120, Minimum 1, Maximum 600.
  ///
  /// A `function` component can contain:
  final pulumi.Input<int?>? gracePeriodSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gracePeriodSeconds': ?gracePeriodSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gracePeriodSeconds: pulumi.decodeOptionalInput(
        map['gracePeriodSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
