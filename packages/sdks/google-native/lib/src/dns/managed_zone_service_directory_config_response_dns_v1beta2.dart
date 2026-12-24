// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_service_directory_config_namespace_response_dns_v1beta2.dart';

/// Contains information about Service Directory-backed zones.
class const ManagedZoneServiceDirectoryConfigResponseDnsV1beta2({
  required final pulumi.Input<String> kind,

  /// Contains information about the namespace associated with the zone.
  required final pulumi.Input<
    ManagedZoneServiceDirectoryConfigNamespaceResponseDnsV1beta2
  >
  namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'namespace':
          pulumi.Input.mapInputValue<
            ManagedZoneServiceDirectoryConfigNamespaceResponseDnsV1beta2,
            Map<String, dynamic>
          >(namespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      namespace: pulumi.decodeObjectInput(
        map['namespace'],
        ManagedZoneServiceDirectoryConfigNamespaceResponseDnsV1beta2.fromMap,
      ),
    );
  }
}
