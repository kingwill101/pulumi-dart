// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Use to configure this PSC connection in tunneling mode. In tunneling mode traffic from consumer to producer will be encapsulated as it crosses the VPC boundary and traffic from producer to consumer will be decapsulated in the same manner.
class const ServiceAttachmentTunnelingConfigResponseComputeBeta({
  /// Specify the encapsulation protocol and what metadata to include in incoming encapsulated packet headers.
  required final pulumi.Input<String> encapsulationProfile,

  /// How this Service Attachment will treat traffic sent to the tunnel_ip, destined for the consumer network.
  required final pulumi.Input<String> routingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encapsulationProfile': encapsulationProfile,
      'routingMode': routingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encapsulationProfile: pulumi.decodeInput(
        map['encapsulationProfile'],
        pulumi.decodeString,
      ),
      routingMode: pulumi.decodeInput(map['routingMode'], pulumi.decodeString),
    );
  }
}
