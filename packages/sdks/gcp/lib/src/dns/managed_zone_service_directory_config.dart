// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_service_directory_config_namespace.dart';

class const ManagedZoneServiceDirectoryConfig({
  /// The namespace associated with the zone.
  /// Structure is documented below.
  required final pulumi.Input<ManagedZoneServiceDirectoryConfigNamespace>
  namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespace':
          pulumi.Input.mapInputValue<
            ManagedZoneServiceDirectoryConfigNamespace,
            Map<String, dynamic>
          >(namespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeObjectInput(
        map['namespace'],
        ManagedZoneServiceDirectoryConfigNamespace.fromMap,
      ),
    );
  }
}
