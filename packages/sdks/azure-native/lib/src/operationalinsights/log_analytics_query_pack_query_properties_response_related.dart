// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The related metadata items for the function.
class const LogAnalyticsQueryPackQueryPropertiesResponseRelated({
  /// The related categories for the function.
  final pulumi.Input<List<String>?>? categories,

  /// The related resource types for the function.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// The related Log Analytics solutions for the function.
  final pulumi.Input<List<String>?>? solutions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': ?categories,
      'resourceTypes': ?resourceTypes,
      'solutions': ?solutions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeOptionalInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      solutions: pulumi.decodeOptionalInput(
        map['solutions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
