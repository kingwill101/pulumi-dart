// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationFilterName({
  /// (case-insensitive) Filter the list of organizations to where the name contains a particular
  /// string.
  final pulumi.Input<String?>? contains,

  /// (case-insensitive) Filter the list of organizations to where the name ends with a particular
  /// string.
  final pulumi.Input<String?>? endsWith,

  /// (case-insensitive) Filter the list of organizations to where the name starts with a
  /// particular string.
  final pulumi.Input<String?>? startsWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contains': ?contains,
      'endsWith': ?endsWith,
      'startsWith': ?startsWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contains: pulumi.decodeOptionalInput(
        map['contains'],
        pulumi.decodeString,
      ),
      endsWith: pulumi.decodeOptionalInput(
        map['endsWith'],
        pulumi.decodeString,
      ),
      startsWith: pulumi.decodeOptionalInput(
        map['startsWith'],
        pulumi.decodeString,
      ),
    );
  }
}
