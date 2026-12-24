// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_service_directory_config_namespace_response.dart';

/// Contains information about Service Directory-backed zones.
class const ManagedZoneServiceDirectoryConfigResponse({
  required final pulumi.Input<String> kind,

  /// Contains information about the namespace associated with the zone.
  required final pulumi.Input<
    ManagedZoneServiceDirectoryConfigNamespaceResponse
  >
  namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'namespace':
          pulumi.Input.mapInputValue<
            ManagedZoneServiceDirectoryConfigNamespaceResponse,
            Map<String, dynamic>
          >(namespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      namespace: pulumi.decodeObjectInput(
        map['namespace'],
        ManagedZoneServiceDirectoryConfigNamespaceResponse.fromMap,
      ),
    );
  }
}
