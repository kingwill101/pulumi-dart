// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Public IP Properties resource.
class const PublicIPAddressProperties({
  /// IP Address. This is static. If the user specifies, we allocate that otherwise allocate from logical network address space.
  final pulumi.Input<String?>? ipAddress,

  /// ipAllocationScope: Azure Reference to a particular IP Pool (ALM) or a LogicalNetwork (ALL) for allocating public IP
  final pulumi.Input<String?>? ipAllocationScope,

  /// Whether the public IP is v4 or v6. Defaults to IPv4
  final pulumi.Input<dynamic>? publicIPAddressVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'ipAllocationScope': ?ipAllocationScope,
      'publicIPAddressVersion': ?publicIPAddressVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAllocationScope: pulumi.decodeOptionalInput(
        map['ipAllocationScope'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        (value) => value,
      ),
    );
  }
}
