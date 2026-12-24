// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Private Connectivity
class const PrivateConnectivityDatastreamV1alpha1({
  final pulumi.Input<String?>? privateConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateConnectionName': ?privateConnectionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateConnectionName: pulumi.decodeOptionalInput(
        map['privateConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
