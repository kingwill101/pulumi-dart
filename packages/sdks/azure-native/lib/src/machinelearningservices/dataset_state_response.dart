// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_state_response_deprecated_by.dart';

/// Dataset state
class const DatasetStateResponse({
  /// Reference to better Dataset or a Definition
  final pulumi.Input<DatasetStateResponseDeprecatedBy?>? deprecatedBy,

  /// eTag description
  required final pulumi.Input<String> etag,

  /// Dataset state
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecatedBy':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetStateResponseDeprecatedBy,
            Map<String, dynamic>
          >(deprecatedBy, (value) => value.toMap()),
      'etag': etag,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecatedBy: pulumi.decodeOptionalObjectInput(
        map['deprecatedBy'],
        DatasetStateResponseDeprecatedBy.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
