// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The NSP logging configuration properties.
class const NspLoggingConfigurationPropertiesResponse({
  /// The log categories to enable in the NSP logging configuration.
  final pulumi.Input<List<String>?>? enabledLogCategories,

  /// The version of the NSP logging configuration.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledLogCategories': ?enabledLogCategories,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledLogCategories: pulumi.decodeOptionalInput(
        map['enabledLogCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
