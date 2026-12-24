// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of properties that can be defined in the context of a specific item type. Each type may have its own properties.
class const ApplicationInsightsComponentAnalyticsItemPropertiesResponse({
  /// A function alias, used when the type of the item is Function
  final pulumi.Input<String?>? functionAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'functionAlias': ?functionAlias};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
