// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_restore_parameters_response.dart';

class const SqlDatabaseGetPropertiesResponseResource({
  /// A system generated property that specified the addressable path of the collections resource.
  final pulumi.Input<String?>? colls,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<String?>? createMode,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB SQL database
  required final pulumi.Input<String> id,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParametersResponse?>? restoreParameters,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,

  /// A system generated property that specifies the addressable path of the users resource.
  final pulumi.Input<String?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colls': ?colls,
      'createMode': ?createMode,
      'etag': etag,
      'id': id,
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParametersResponse,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'rid': rid,
      'ts': ts,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colls: pulumi.decodeOptionalInput(map['colls'], pulumi.decodeString),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParametersResponse.fromMap,
      ),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
      users: pulumi.decodeOptionalInput(map['users'], pulumi.decodeString),
    );
  }
}
