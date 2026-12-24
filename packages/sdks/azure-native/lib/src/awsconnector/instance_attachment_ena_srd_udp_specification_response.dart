// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceAttachmentEnaSrdUdpSpecification
class const InstanceAttachmentEnaSrdUdpSpecificationResponse({
  /// &lt;p&gt;Indicates whether UDP traffic to and from the instance uses ENA Express. To specify this setting, you must first enable ENA Express.&lt;/p&gt;
  final pulumi.Input<bool?>? enaSrdUdpEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enaSrdUdpEnabled': ?enaSrdUdpEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdUdpEnabled: pulumi.decodeOptionalInput(
        map['enaSrdUdpEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
