// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_credentials_response.dart';

/// Mapping of data connector credentials.
class const DataConnectorCredentialMapResponse({
  /// The key representing the credential.
  required final pulumi.Input<String> key,

  /// The data connector credential value.
  required final pulumi.Input<DataConnectorCredentialsResponse> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'value':
          pulumi.Input.mapInputValue<
            DataConnectorCredentialsResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        DataConnectorCredentialsResponse.fromMap,
      ),
    );
  }
}
