// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The estimated price info for using a VM of a particular OS type, tier, etc.
class const EstimatedVMPriceResponse({
  /// Operating system type used by the VM.
  required final pulumi.Input<String> osType,

  /// The price charged for using the VM.
  required final pulumi.Input<double> retailPrice,

  /// The type of the VM.
  required final pulumi.Input<String> vmTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'osType': osType,
      'retailPrice': retailPrice,
      'vmTier': vmTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      retailPrice: pulumi.decodeInput(map['retailPrice'], pulumi.decodeNumber),
      vmTier: pulumi.decodeInput(map['vmTier'], pulumi.decodeString),
    );
  }
}
