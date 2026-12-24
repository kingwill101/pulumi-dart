// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceTune({
  /// Specifies the size of the sound buffer for the network interface.
  required final pulumi.Input<double> sndBuf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sndBuf': sndBuf};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(sndBuf: pulumi.decodeInput(map['sndBuf'], pulumi.decodeNumber));
  }
}
