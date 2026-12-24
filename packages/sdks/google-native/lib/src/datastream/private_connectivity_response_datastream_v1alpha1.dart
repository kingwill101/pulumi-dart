// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Connectivity
class const PrivateConnectivityResponseDatastreamV1alpha1({
  required final pulumi.Input<String> privateConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateConnectionName': privateConnectionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateConnectionName: pulumi.decodeInput(
        map['privateConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
