// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired outbound IP resources for Azure Spring Apps resource.
class const NetworkProfileResponseOutboundIPs({
  /// A list of public IP addresses.
  required final pulumi.Input<List<String>> publicIPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicIPs': publicIPs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIPs: pulumi.decodeInput(
        map['publicIPs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
