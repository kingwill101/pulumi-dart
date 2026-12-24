// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_lens.dart';

/// Dashboard Properties with Provisioning state
class const DashboardPropertiesWithProvisioningState({
  /// The dashboard lenses.
  final pulumi.Input<List<DashboardLens>?>? lenses,

  /// The dashboard metadata.
  final pulumi.Input<dynamic>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lenses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardLens>,
            List<Map<String, dynamic>>
          >(
            lenses,
            (value) =>
                pulumi.Input.encodeList<DashboardLens, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metadata': ?metadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lenses: pulumi.decodeOptionalInput(
        map['lenses'],
        (value) => pulumi.decodeObjectList(value, DashboardLens.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
    );
  }
}
