// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_alloydb_settings.dart';

class const ConnectionProfileAlloydb({
  /// Required. The AlloyDB cluster ID that this connection profile is associated with.
  required final pulumi.Input<String> clusterId,

  /// Immutable. Metadata used to create the destination AlloyDB cluster.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileAlloydbSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileAlloydbSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        ConnectionProfileAlloydbSettings.fromMap,
      ),
    );
  }
}
