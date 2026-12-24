// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forest_trust.dart';

/// Settings for Resource Forest
class const ResourceForestSettings({
  /// Resource Forest
  final pulumi.Input<String?>? resourceForest,

  /// List of settings for Resource Forest
  final pulumi.Input<List<ForestTrust>?>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceForest': ?resourceForest,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ForestTrust>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<ForestTrust, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceForest: pulumi.decodeOptionalInput(
        map['resourceForest'],
        pulumi.decodeString,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, ForestTrust.fromMap),
      ),
    );
  }
}
