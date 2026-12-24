// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_reference.dart';

/// Data proxy properties for a managed dedicated integration runtime.
class const IntegrationRuntimeDataProxyProperties({
  /// The self-hosted integration runtime reference.
  final pulumi.Input<EntityReference?>? connectVia,

  /// The path to contain the staged data in the Blob storage.
  final pulumi.Input<String?>? path,

  /// The staging linked service reference.
  final pulumi.Input<EntityReference?>? stagingLinkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            EntityReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'path': ?path,
      'stagingLinkedService':
          ?pulumi.Input.mapOptionalInputValue<
            EntityReference,
            Map<String, dynamic>
          >(stagingLinkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        EntityReference.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      stagingLinkedService: pulumi.decodeOptionalObjectInput(
        map['stagingLinkedService'],
        EntityReference.fromMap,
      ),
    );
  }
}
