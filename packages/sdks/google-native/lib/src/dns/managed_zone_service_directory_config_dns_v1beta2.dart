// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_service_directory_config_namespace_dns_v1beta2.dart';

/// Contains information about Service Directory-backed zones.
class const ManagedZoneServiceDirectoryConfigDnsV1beta2({
  final pulumi.Input<String?>? kind,

  /// Contains information about the namespace associated with the zone.
  final pulumi.Input<ManagedZoneServiceDirectoryConfigNamespaceDnsV1beta2?>?
  namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'namespace':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZoneServiceDirectoryConfigNamespaceDnsV1beta2,
            Map<String, dynamic>
          >(namespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalObjectInput(
        map['namespace'],
        ManagedZoneServiceDirectoryConfigNamespaceDnsV1beta2.fromMap,
      ),
    );
  }
}
