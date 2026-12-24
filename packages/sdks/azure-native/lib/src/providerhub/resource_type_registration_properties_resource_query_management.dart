// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource query management options.
class const ResourceTypeRegistrationPropertiesResourceQueryManagement({
  /// Filter option.
  final pulumi.Input<dynamic>? filterOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterOption': ?filterOption};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterOption: pulumi.decodeOptionalInput(
        map['filterOption'],
        (value) => value,
      ),
    );
  }
}
