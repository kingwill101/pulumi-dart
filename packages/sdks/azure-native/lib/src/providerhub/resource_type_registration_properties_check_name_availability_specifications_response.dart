// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The check name availability specifications.
class const ResourceTypeRegistrationPropertiesCheckNameAvailabilitySpecificationsResponse({
  /// Whether default validation is enabled.
  final pulumi.Input<bool?>? enableDefaultValidation,

  /// The resource types with custom validation.
  final pulumi.Input<List<String>?>? resourceTypesWithCustomValidation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableDefaultValidation': ?enableDefaultValidation,
      'resourceTypesWithCustomValidation': ?resourceTypesWithCustomValidation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableDefaultValidation: pulumi.decodeOptionalInput(
        map['enableDefaultValidation'],
        pulumi.decodeBool,
      ),
      resourceTypesWithCustomValidation: pulumi.decodeOptionalInput(
        map['resourceTypesWithCustomValidation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
