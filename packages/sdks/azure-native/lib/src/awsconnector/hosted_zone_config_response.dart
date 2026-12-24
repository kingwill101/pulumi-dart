// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of HostedZoneConfig
class const HostedZoneConfigResponse({
  /// Any comments that you want to include about the hosted zone.
  final pulumi.Input<String?>? comment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comment': ?comment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
    );
  }
}
