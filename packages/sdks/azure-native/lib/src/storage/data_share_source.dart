// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_share_connection.dart';
import 'managed_identity_auth_properties.dart';

/// The properties of data share source
class const DataShareSource({
  /// Details for how to authenticate to the backing data store.
  required final pulumi.Input<ManagedIdentityAuthProperties> authProperties,

  /// Details for how to connect to the backing data store.
  required final pulumi.Input<DataShareConnection> connection,

  /// The type of the backing data source for storage connector
  /// Expected value is 'DataShare'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProperties':
          pulumi.Input.mapInputValue<
            ManagedIdentityAuthProperties,
            Map<String, dynamic>
          >(authProperties, (value) => value.toMap()),
      'connection':
          pulumi.Input.mapInputValue<DataShareConnection, Map<String, dynamic>>(
            connection,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProperties: pulumi.decodeObjectInput(
        map['authProperties'],
        ManagedIdentityAuthProperties.fromMap,
      ),
      connection: pulumi.decodeObjectInput(
        map['connection'],
        DataShareConnection.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
