// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_credentials.dart';

/// Mapping of data connector credentials.
class const DataConnectorCredentialMap({
  /// The key representing the credential.
  required final pulumi.Input<String> key,

  /// The data connector credential value.
  required final pulumi.Input<DataConnectorCredentials> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'value':
          pulumi.Input.mapInputValue<
            DataConnectorCredentials,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        DataConnectorCredentials.fromMap,
      ),
    );
  }
}
