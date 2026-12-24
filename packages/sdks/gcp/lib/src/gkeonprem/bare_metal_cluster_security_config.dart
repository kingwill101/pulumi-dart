// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_security_config_authorization.dart';

class const BareMetalClusterSecurityConfig({
  /// Configures user access to the Bare Metal User cluster.
  /// Structure is documented below.
  final pulumi.Input<BareMetalClusterSecurityConfigAuthorization?>?
  authorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterSecurityConfigAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        BareMetalClusterSecurityConfigAuthorization.fromMap,
      ),
    );
  }
}
