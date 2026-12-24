// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_transforms_managed_request_header.dart';
import 'get_managed_transforms_managed_response_header.dart';

/// Result data returned by getManagedTransforms.
class const GetManagedTransformsResult({
  /// The unique ID of the zone.
  final String? id,

  /// The list of Managed Request Transforms.
  final List<GetManagedTransformsManagedRequestHeader>? managedRequestHeaders,

  /// The list of Managed Response Transforms.
  final List<GetManagedTransformsManagedResponseHeader>? managedResponseHeaders,

  /// The unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedRequestHeaders': ?switch (managedRequestHeaders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedTransformsManagedRequestHeader,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedResponseHeaders': ?switch (managedResponseHeaders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedTransformsManagedResponseHeader,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedRequestHeaders: pulumi.decodeOptional(
        map['managedRequestHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedTransformsManagedRequestHeader.fromMap,
        ),
      ),
      managedResponseHeaders: pulumi.decodeOptional(
        map['managedResponseHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedTransformsManagedResponseHeader.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
