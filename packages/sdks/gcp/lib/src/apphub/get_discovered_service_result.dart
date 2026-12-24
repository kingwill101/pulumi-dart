// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_discovered_service_service_property.dart';
import 'get_discovered_service_service_reference.dart';

/// Result data returned by getDiscoveredService.
class const GetDiscoveredServiceResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location that the underlying resource resides in.
  final String? location,

  /// Resource name of a Service. Format: "projects/{host-project-id}/locations/{location}/applications/{application-id}/services/{service-id}".
  final String? name,
  final String? project,

  /// Properties of an underlying compute resource that can comprise a Service. Structure is documented below
  final List<GetDiscoveredServiceServiceProperty>? serviceProperties,

  /// Reference to an underlying networking resource that can comprise a Service. Structure is documented below
  final List<GetDiscoveredServiceServiceReference>? serviceReferences,
  final String? serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serviceProperties': ?switch (serviceProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiscoveredServiceServiceProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceReferences': ?switch (serviceReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiscoveredServiceServiceReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceUri': ?serviceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      serviceProperties: pulumi.decodeOptional(
        map['serviceProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiscoveredServiceServiceProperty.fromMap,
        ),
      ),
      serviceReferences: pulumi.decodeOptional(
        map['serviceReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiscoveredServiceServiceReference.fromMap,
        ),
      ),
      serviceUri: pulumi.decodeOptional(map['serviceUri'], pulumi.decodeString),
    );
  }
}
