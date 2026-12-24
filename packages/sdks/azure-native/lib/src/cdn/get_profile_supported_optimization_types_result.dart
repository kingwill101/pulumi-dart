// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProfileSupportedOptimizationTypes.
class const GetProfileSupportedOptimizationTypesResult({
  /// Supported optimization types for a profile.
  final List<String>? supportedOptimizationTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportedOptimizationTypes': ?supportedOptimizationTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedOptimizationTypes: pulumi.decodeOptional(
        map['supportedOptimizationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
