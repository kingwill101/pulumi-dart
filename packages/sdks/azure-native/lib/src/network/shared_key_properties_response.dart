// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for SharedKey.
class const SharedKeyPropertiesResponse({
  /// The provisioning state of the SharedKey resource.
  required final pulumi.Input<String> provisioningState,

  /// The value of the shared key for the vpn link connection.
  final pulumi.Input<String?>? sharedKey,

  /// The length of the shared key for the vpn link connection.
  final pulumi.Input<int?>? sharedKeyLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'sharedKey': ?sharedKey,
      'sharedKeyLength': ?sharedKeyLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
      sharedKeyLength: pulumi.decodeOptionalInput(
        map['sharedKeyLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
