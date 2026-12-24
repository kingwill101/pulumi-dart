// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alloy_db_settings.dart';

/// Specifies required connection parameters, and the parameters required to create an AlloyDB destination cluster.
class const AlloyDbConnectionProfile({
  /// The AlloyDB cluster ID that this connection profile is associated with.
  required final pulumi.Input<String> clusterId,

  /// Immutable. Metadata used to create the destination AlloyDB cluster.
  final pulumi.Input<AlloyDbSettings?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            AlloyDbSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        AlloyDbSettings.fromMap,
      ),
    );
  }
}
