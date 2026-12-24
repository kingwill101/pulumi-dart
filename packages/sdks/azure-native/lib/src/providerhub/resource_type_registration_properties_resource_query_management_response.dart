// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource query management options.
class const ResourceTypeRegistrationPropertiesResourceQueryManagementResponse({
  /// Filter option.
  final pulumi.Input<String?>? filterOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filterOption': ?filterOption};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterOption: pulumi.decodeOptionalInput(
        map['filterOption'],
        pulumi.decodeString,
      ),
    );
  }
}
