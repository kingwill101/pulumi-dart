// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_strong_session_affinity_cookie_ttl.dart';

class const BackendServiceStrongSessionAffinityCookie({
  /// Name of the cookie.
  final pulumi.Input<String?>? name,

  /// Path to set for the cookie.
  final pulumi.Input<String?>? path,

  /// Lifetime of the cookie.
  /// Structure is documented below.
  final pulumi.Input<BackendServiceStrongSessionAffinityCookieTtl?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'path': ?path,
      'ttl':
          ?pulumi.Input.mapOptionalInputValue<
            BackendServiceStrongSessionAffinityCookieTtl,
            Map<String, dynamic>
          >(ttl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalObjectInput(
        map['ttl'],
        BackendServiceStrongSessionAffinityCookieTtl.fromMap,
      ),
    );
  }
}
