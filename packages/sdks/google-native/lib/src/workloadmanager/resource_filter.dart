// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance_filter.dart';

/// Message describing resource filters
class const ResourceFilter({
  /// Filter compute engine resource
  final pulumi.Input<GceInstanceFilter?>? gceInstanceFilter,

  /// The label used for filter resource
  final pulumi.Input<Map<String, String>?>? inclusionLabels,

  /// The id pattern for filter resource
  final pulumi.Input<List<String>?>? resourceIdPatterns,

  /// The scopes of evaluation resource
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstanceFilter':
          ?pulumi.Input.mapOptionalInputValue<
            GceInstanceFilter,
            Map<String, dynamic>
          >(gceInstanceFilter, (value) => value.toMap()),
      'inclusionLabels': ?inclusionLabels,
      'resourceIdPatterns': ?resourceIdPatterns,
      'scopes': ?scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstanceFilter: pulumi.decodeOptionalObjectInput(
        map['gceInstanceFilter'],
        GceInstanceFilter.fromMap,
      ),
      inclusionLabels: pulumi.decodeOptionalInput(
        map['inclusionLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceIdPatterns: pulumi.decodeOptionalInput(
        map['resourceIdPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
