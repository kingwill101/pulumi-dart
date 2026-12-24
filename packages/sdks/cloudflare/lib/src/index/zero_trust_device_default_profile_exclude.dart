// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDeviceDefaultProfileExclude({
  /// The address in CIDR format to exclude from the tunnel. If `address` is present, `host` must not be present.
  final pulumi.Input<String?>? address,

  /// A description of the Split Tunnel item, displayed in the client UI.
  final pulumi.Input<String?>? description,

  /// The domain name to exclude from the tunnel. If `host` is present, `address` must not be present.
  final pulumi.Input<String?>? host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'description': ?description,
      'host': ?host,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
    );
  }
}
