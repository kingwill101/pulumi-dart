// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityTokenServicePreferences resources.
class const SecurityTokenServicePreferencesState({
  /// The version of the STS global endpoint token. Valid values: `v1Token`, `v2Token`.
  final pulumi.Input<String?>? globalEndpointTokenVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalEndpointTokenVersion': ?globalEndpointTokenVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalEndpointTokenVersion: pulumi.decodeOptionalInput(
        map['globalEndpointTokenVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
