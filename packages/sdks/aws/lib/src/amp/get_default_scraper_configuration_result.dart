// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDefaultScraperConfiguration.
class const GetDefaultScraperConfigurationResult({
  /// Configuration file.
  final String? configuration,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptional(
        map['configuration'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
