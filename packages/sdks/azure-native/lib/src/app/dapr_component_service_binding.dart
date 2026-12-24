// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_service_bind_metadata.dart';

/// Configuration to bind a Dapr Component to a dev ContainerApp Service
class const DaprComponentServiceBinding({
  /// Service bind metadata
  final pulumi.Input<DaprServiceBindMetadata?>? metadata,

  /// Name of the service bind
  final pulumi.Input<String?>? name,

  /// Resource id of the target service
  final pulumi.Input<String?>? serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            DaprServiceBindMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'name': ?name,
      'serviceId': ?serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        DaprServiceBindMetadata.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
    );
  }
}
