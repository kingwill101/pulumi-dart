// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SourceConfiguration
class const SourceConfigurationResponse({
  /// The name of the application associated with the configuration.
  final pulumi.Input<String?>? applicationName,

  /// The name of the configuration template.
  final pulumi.Input<String?>? templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'templateName': ?templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
