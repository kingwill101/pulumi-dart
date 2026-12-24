// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Severity level per category configuration for PR Annotations.
class const CategoryConfigurationResponse({
  /// Rule categories.
  /// Code - code scanning results.
  /// Artifact scanning results.
  /// Dependencies scanning results.
  /// IaC results.
  /// Secrets scanning results.
  /// Container scanning results.
  final pulumi.Input<String?>? category,

  /// Gets or sets minimum severity level for a given category.
  final pulumi.Input<String?>? minimumSeverityLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'minimumSeverityLevel': ?minimumSeverityLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      minimumSeverityLevel: pulumi.decodeOptionalInput(
        map['minimumSeverityLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
