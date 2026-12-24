// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for ownership voucher.
class const OwnershipVoucherDetailsResponse({
  /// Owner key type
  required final pulumi.Input<String> ownerKeyType,

  /// Ownership voucher in base64 encoded format
  required final pulumi.Input<String> ownershipVoucher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ownerKeyType': ownerKeyType,
      'ownershipVoucher': ownershipVoucher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ownerKeyType: pulumi.decodeInput(
        map['ownerKeyType'],
        pulumi.decodeString,
      ),
      ownershipVoucher: pulumi.decodeInput(
        map['ownershipVoucher'],
        pulumi.decodeString,
      ),
    );
  }
}
