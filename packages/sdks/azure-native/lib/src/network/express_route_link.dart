// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_route_link_mac_sec_config.dart';

/// ExpressRouteLink child resource definition.
class const ExpressRouteLink({
  /// Administrative state of the physical port.
  final pulumi.Input<dynamic>? adminState,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// MacSec configuration.
  final pulumi.Input<ExpressRouteLinkMacSecConfig?>? macSecConfig,

  /// Name of child port resource that is unique among child port resources of the parent.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminState': ?adminState,
      'id': ?id,
      'macSecConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressRouteLinkMacSecConfig,
            Map<String, dynamic>
          >(macSecConfig, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        (value) => value,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      macSecConfig: pulumi.decodeOptionalObjectInput(
        map['macSecConfig'],
        ExpressRouteLinkMacSecConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
