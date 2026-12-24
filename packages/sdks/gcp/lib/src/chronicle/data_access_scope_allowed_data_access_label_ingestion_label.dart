// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAccessScopeAllowedDataAccessLabelIngestionLabel({
  /// Required. The key of the ingestion label. Always required.
  required final pulumi.Input<String> ingestionLabelKey,

  /// Optional. The value of the ingestion label. Optional. An object
  /// with no provided value and some key provided would match
  /// against the given key and ANY value.
  final pulumi.Input<String?>? ingestionLabelValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingestionLabelKey': ingestionLabelKey,
      'ingestionLabelValue': ?ingestionLabelValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingestionLabelKey: pulumi.decodeInput(
        map['ingestionLabelKey'],
        pulumi.decodeString,
      ),
      ingestionLabelValue: pulumi.decodeOptionalInput(
        map['ingestionLabelValue'],
        pulumi.decodeString,
      ),
    );
  }
}
