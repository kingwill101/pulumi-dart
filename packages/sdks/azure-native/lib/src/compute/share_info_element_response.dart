// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ShareInfoElementResponse({
  /// A relative URI containing the ID of the VM that has the disk attached.
  required final pulumi.Input<String> vmUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vmUri': vmUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vmUri: pulumi.decodeInput(map['vmUri'], pulumi.decodeString));
  }
}
