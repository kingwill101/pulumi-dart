// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_share_connection_response.dart';
import 'managed_identity_auth_properties_response.dart';

/// The properties of data share source
class const DataShareSourceResponse({
  /// Details for how to authenticate to the backing data store.
  required final pulumi.Input<ManagedIdentityAuthPropertiesResponse>
  authProperties,

  /// Details for how to connect to the backing data store.
  required final pulumi.Input<DataShareConnectionResponse> connection,

  /// The type of the backing data source for storage connector
  /// Expected value is 'DataShare'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProperties':
          pulumi.Input.mapInputValue<
            ManagedIdentityAuthPropertiesResponse,
            Map<String, dynamic>
          >(authProperties, (value) => value.toMap()),
      'connection':
          pulumi.Input.mapInputValue<
            DataShareConnectionResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProperties: pulumi.decodeObjectInput(
        map['authProperties'],
        ManagedIdentityAuthPropertiesResponse.fromMap,
      ),
      connection: pulumi.decodeObjectInput(
        map['connection'],
        DataShareConnectionResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
