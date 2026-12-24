// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataConnector Properties.
class const DataConnectorPropertiesResponse({
  /// AuthCredentials abstract base class for Auth Purpose.
  required final pulumi.Input<dynamic> credentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentials': credentials};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeInput(map['credentials'], (value) => value),
    );
  }
}
