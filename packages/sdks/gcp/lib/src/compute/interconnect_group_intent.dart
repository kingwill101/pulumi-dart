// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectGroupIntent({
  /// The reliability the user intends this group to be capable of, in terms
  /// of the Interconnect product SLAs.
  /// Possible values are: `PRODUCTION_NON_CRITICAL`, `PRODUCTION_CRITICAL`, `NO_SLA`, `AVAILABILITY_SLA_UNSPECIFIED`.
  final pulumi.Input<String?>? topologyCapability,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topologyCapability': ?topologyCapability};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topologyCapability: pulumi.decodeOptionalInput(
        map['topologyCapability'],
        pulumi.decodeString,
      ),
    );
  }
}
