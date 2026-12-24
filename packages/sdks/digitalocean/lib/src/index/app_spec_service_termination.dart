// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecServiceTermination({
  /// The number of seconds to wait between selecting a container instance for termination and issuing the TERM signal. Selecting a container instance for termination begins an asynchronous drain of new requests on upstream load-balancers. Default: 15 seconds, Minimum 1, Maximum 110.
  ///
  /// A `staticSite` can contain:
  final pulumi.Input<int?>? drainSeconds,

  /// The number of seconds to wait between sending a TERM signal to a container and issuing a KILL which causes immediate shutdown. Default: 120, Minimum 1, Maximum 600.
  ///
  /// A `function` component can contain:
  final pulumi.Input<int?>? gracePeriodSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drainSeconds': ?drainSeconds,
      'gracePeriodSeconds': ?gracePeriodSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drainSeconds: pulumi.decodeOptionalInput(
        map['drainSeconds'],
        pulumi.decodeInt,
      ),
      gracePeriodSeconds: pulumi.decodeOptionalInput(
        map['gracePeriodSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
