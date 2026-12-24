// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Automanage configuration profile assignment properties.
class const ConfigurationProfileAssignmentPropertiesResponse({
  /// The Automanage configurationProfile ARM Resource URI.
  final pulumi.Input<String?>? configurationProfile,

  /// The status of onboarding, which only appears in the response.
  required final pulumi.Input<String> status,

  /// The target VM resource URI
  required final pulumi.Input<String> targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationProfile': ?configurationProfile,
      'status': status,
      'targetId': targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationProfile: pulumi.decodeOptionalInput(
        map['configurationProfile'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
    );
  }
}
