// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_entities_definition.dart';

/// Encryption properties for databricks workspace. Supported in both Serverless and Hybrid ComputeMode workspace.
class const WorkspacePropertiesEncryption({
  /// Encryption entities definition for the workspace.
  required final pulumi.Input<EncryptionEntitiesDefinition> entities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entities':
          pulumi.Input.mapInputValue<
            EncryptionEntitiesDefinition,
            Map<String, dynamic>
          >(entities, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entities: pulumi.decodeObjectInput(
        map['entities'],
        EncryptionEntitiesDefinition.fromMap,
      ),
    );
  }
}
