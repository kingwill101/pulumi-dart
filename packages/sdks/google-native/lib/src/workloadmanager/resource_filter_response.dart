// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance_filter_response.dart';

/// Message describing resource filters
class const ResourceFilterResponse({
  /// Filter compute engine resource
  required final pulumi.Input<GceInstanceFilterResponse> gceInstanceFilter,

  /// The label used for filter resource
  required final pulumi.Input<Map<String, String>> inclusionLabels,

  /// The id pattern for filter resource
  required final pulumi.Input<List<String>> resourceIdPatterns,

  /// The scopes of evaluation resource
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstanceFilter':
          pulumi.Input.mapInputValue<
            GceInstanceFilterResponse,
            Map<String, dynamic>
          >(gceInstanceFilter, (value) => value.toMap()),
      'inclusionLabels': inclusionLabels,
      'resourceIdPatterns': resourceIdPatterns,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstanceFilter: pulumi.decodeObjectInput(
        map['gceInstanceFilter'],
        GceInstanceFilterResponse.fromMap,
      ),
      inclusionLabels: pulumi.decodeInput(
        map['inclusionLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceIdPatterns: pulumi.decodeInput(
        map['resourceIdPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
