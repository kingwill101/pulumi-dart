// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'engine_split_traffic_split.dart';

/// Input properties used for looking up and filtering EngineSplitTraffic resources.
class const EngineSplitTrafficState({
  /// If set to true traffic will be migrated to this version.
  final pulumi.Input<bool?>? migrateTraffic,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the service these settings apply to.
  final pulumi.Input<String?>? service,

  /// Mapping that defines fractional HTTP traffic diversion to different versions within the service.
  /// Structure is documented below.
  final pulumi.Input<EngineSplitTrafficSplit?>? split,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrateTraffic': ?migrateTraffic,
      'project': ?project,
      'service': ?service,
      'split':
          ?pulumi.Input.mapOptionalInputValue<
            EngineSplitTrafficSplit,
            Map<String, dynamic>
          >(split, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrateTraffic: pulumi.decodeOptionalInput(
        map['migrateTraffic'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      split: pulumi.decodeOptionalObjectInput(
        map['split'],
        EngineSplitTrafficSplit.fromMap,
      ),
    );
  }
}
