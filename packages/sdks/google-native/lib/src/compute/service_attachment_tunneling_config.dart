// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_attachment_tunneling_config_encapsulation_profile.dart';
import 'service_attachment_tunneling_config_routing_mode.dart';

/// Use to configure this PSC connection in tunneling mode. In tunneling mode traffic from consumer to producer will be encapsulated as it crosses the VPC boundary and traffic from producer to consumer will be decapsulated in the same manner.
class const ServiceAttachmentTunnelingConfig({
  /// Specify the encapsulation protocol and what metadata to include in incoming encapsulated packet headers.
  final pulumi.Input<ServiceAttachmentTunnelingConfigEncapsulationProfile?>?
  encapsulationProfile,

  /// How this Service Attachment will treat traffic sent to the tunnel_ip, destined for the consumer network.
  final pulumi.Input<ServiceAttachmentTunnelingConfigRoutingMode?>? routingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encapsulationProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttachmentTunnelingConfigEncapsulationProfile,
            String
          >(encapsulationProfile, (value) => value.wireValue),
      'routingMode':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAttachmentTunnelingConfigRoutingMode,
            String
          >(routingMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encapsulationProfile: pulumi.decodeEnumOptionalInput(
        map['encapsulationProfile'],
        ServiceAttachmentTunnelingConfigEncapsulationProfile.fromValue,
      ),
      routingMode: pulumi.decodeEnumOptionalInput(
        map['routingMode'],
        ServiceAttachmentTunnelingConfigRoutingMode.fromValue,
      ),
    );
  }
}
