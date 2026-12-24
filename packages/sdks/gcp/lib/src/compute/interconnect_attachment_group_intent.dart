// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectAttachmentGroupIntent({
  /// Which SLA the user intends this group to support.
  /// Possible values are: `PRODUCTION_NON_CRITICAL`, `PRODUCTION_CRITICAL`, `NO_SLA`, `AVAILABILITY_SLA_UNSPECIFIED`.
  final pulumi.Input<String?>? availabilitySla,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'availabilitySla': ?availabilitySla};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySla: pulumi.decodeOptionalInput(
        map['availabilitySla'],
        pulumi.decodeString,
      ),
    );
  }
}
