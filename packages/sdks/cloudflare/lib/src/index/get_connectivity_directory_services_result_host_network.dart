// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectivityDirectoryServicesResultHostNetwork({
  required final pulumi.Input<String> tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tunnelId': tunnelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
    );
  }
}
