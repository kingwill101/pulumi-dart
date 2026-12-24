// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_attachment_ena_srd_udp_specification.dart';

/// Definition of InstanceAttachmentEnaSrdSpecification
class const InstanceAttachmentEnaSrdSpecification({
  /// &lt;p&gt;Indicates whether ENA Express is enabled for the network interface.&lt;/p&gt;
  final pulumi.Input<bool?>? enaSrdEnabled,

  /// &lt;p&gt;Configures ENA Express for UDP network traffic.&lt;/p&gt;
  final pulumi.Input<InstanceAttachmentEnaSrdUdpSpecification?>?
  enaSrdUdpSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enaSrdEnabled': ?enaSrdEnabled,
      'enaSrdUdpSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAttachmentEnaSrdUdpSpecification,
            Map<String, dynamic>
          >(enaSrdUdpSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enaSrdEnabled: pulumi.decodeOptionalInput(
        map['enaSrdEnabled'],
        pulumi.decodeBool,
      ),
      enaSrdUdpSpecification: pulumi.decodeOptionalObjectInput(
        map['enaSrdUdpSpecification'],
        InstanceAttachmentEnaSrdUdpSpecification.fromMap,
      ),
    );
  }
}
