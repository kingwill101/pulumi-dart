// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FloorsettingFilterConfigRaiSettingsRaiFilter({
  /// Possible values:
  /// LOW_AND_ABOVE
  /// MEDIUM_AND_ABOVE
  /// HIGH
  final pulumi.Input<String?>? confidenceLevel,

  /// Possible values:
  /// SEXUALLY_EXPLICIT
  /// HATE_SPEECH
  /// HARASSMENT
  /// DANGEROUS
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceLevel': ?confidenceLevel,
      'filterType': filterType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        pulumi.decodeString,
      ),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
