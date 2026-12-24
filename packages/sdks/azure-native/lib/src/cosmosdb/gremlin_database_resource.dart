// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_restore_parameters.dart';

/// Cosmos DB Gremlin database resource object
class const GremlinDatabaseResource({
  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<dynamic>? createMode,

  /// Name of the Cosmos DB Gremlin database
  required final pulumi.Input<String> id,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParameters?>? restoreParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createMode': ?createMode,
      'id': id,
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParameters.fromMap,
      ),
    );
  }
}
