// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceAttachmentsServiceAttachmentTunnelingConfig({
  /// The encapsulation profile for tunneling traffic.
  required final pulumi.Input<String> encapsulationProfile,

  /// The routing mode for tunneling traffic.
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
