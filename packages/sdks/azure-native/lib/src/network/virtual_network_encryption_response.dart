// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if encryption is enabled on virtual network and if VM without encryption is allowed in encrypted VNet.
class const VirtualNetworkEncryptionResponse({
  /// Indicates if encryption is enabled on the virtual network.
  required final pulumi.Input<bool> enabled,

  /// If the encrypted VNet allows VM that does not support encryption. This field is for future support, AllowUnencrypted is the only supported value at general availability.
  final pulumi.Input<String?>? enforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'enforcement': ?enforcement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      enforcement: pulumi.decodeOptionalInput(
        map['enforcement'],
        pulumi.decodeString,
      ),
    );
  }
}
