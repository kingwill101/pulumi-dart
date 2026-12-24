// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkForwardNatPort({
  /// Sets the ending port number for the NAT port range.
  required final pulumi.Input<double> end,

  /// Specifies the starting port number for the NAT port range.
  required final pulumi.Input<double> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeNumber),
      start: pulumi.decodeInput(map['start'], pulumi.decodeNumber),
    );
  }
}
