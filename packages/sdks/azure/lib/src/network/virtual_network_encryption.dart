// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNetworkEncryption({
  /// Specifies if the encrypted Virtual Network allows VM that does not support encryption. Possible values are `DropUnencrypted` and `AllowUnencrypted`.
  ///
  /// &gt; **Note:** Currently `AllowUnencrypted` is the only supported value for the `enforcement` property as `DropUnencrypted` is not yet in public preview or general availability. Please see the [official documentation](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-encryption-overview#limitations) for more information.
  required final pulumi.Input<String> enforcement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforcement': enforcement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcement: pulumi.decodeInput(map['enforcement'], pulumi.decodeString),
    );
  }
}
