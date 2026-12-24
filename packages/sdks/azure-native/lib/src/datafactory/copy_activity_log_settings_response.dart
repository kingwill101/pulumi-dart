// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for copy activity log.
class const CopyActivityLogSettingsResponse({
  /// Specifies whether to enable reliable logging. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableReliableLogging,

  /// Gets or sets the log level, support: Info, Warning. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? logLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableReliableLogging': ?enableReliableLogging,
      'logLevel': ?logLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableReliableLogging: pulumi.decodeOptionalInput(
        map['enableReliableLogging'],
        (value) => value,
      ),
      logLevel: pulumi.decodeOptionalInput(map['logLevel'], (value) => value),
    );
  }
}
