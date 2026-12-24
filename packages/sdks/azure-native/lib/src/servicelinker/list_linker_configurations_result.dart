// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_configuration_response.dart';

/// Result data returned by listLinkerConfigurations.
class const ListLinkerConfigurationsResult({
  /// The configuration properties for source resource.
  final List<SourceConfigurationResponse>? configurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SourceConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, SourceConfigurationResponse.fromMap),
      ),
    );
  }
}
