// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_restore_parameters_response.dart';

class const MongoDBDatabaseGetPropertiesResponseResource({
  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<String?>? createMode,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB MongoDB database
  required final pulumi.Input<String> id,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParametersResponse?>? restoreParameters,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
