// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_backend_service_strong_session_affinity_cooky_ttl.dart';

class const GetRegionBackendServiceStrongSessionAffinityCooky({
  /// The name of the regional backend service.
  required final pulumi.Input<String> name,

  /// Path to set for the cookie.
  required final pulumi.Input<String> path,

  /// Lifetime of the cookie.
  required final pulumi.Input<
    List<GetRegionBackendServiceStrongSessionAffinityCookyTtl>
  >
  ttls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'path': path,
      'ttls':
          pulumi.Input.mapInputValue<
            List<GetRegionBackendServiceStrongSessionAffinityCookyTtl>,
            List<Map<String, dynamic>>
          >(
            ttls,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionBackendServiceStrongSessionAffinityCookyTtl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      ttls: pulumi.decodeInput(
        map['ttls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionBackendServiceStrongSessionAffinityCookyTtl.fromMap,
        ),
      ),
    );
  }
}
