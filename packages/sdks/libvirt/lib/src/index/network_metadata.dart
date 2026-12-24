// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkMetadata({
  /// Configures XML-based metadata for the network.
  required final pulumi.Input<String> xml,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'xml': xml};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(xml: pulumi.decodeInput(map['xml'], pulumi.decodeString));
  }
}
