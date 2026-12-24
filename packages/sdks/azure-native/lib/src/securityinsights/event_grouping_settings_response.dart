// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Event grouping settings property bag.
class const EventGroupingSettingsResponse({
  /// The event grouping aggregation kinds
  final pulumi.Input<String?>? aggregationKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aggregationKind': ?aggregationKind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationKind: pulumi.decodeOptionalInput(
        map['aggregationKind'],
        pulumi.decodeString,
      ),
    );
  }
}
