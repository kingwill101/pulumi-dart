// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Onboarding information
class const OnboardingResponse({
  /// The location of the development portal
  final pulumi.Input<List<String>?>? developerPortalUri,

  /// Onboarding guide.
  final pulumi.Input<String?>? instructions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'developerPortalUri': ?developerPortalUri,
      'instructions': ?instructions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      developerPortalUri: pulumi.decodeOptionalInput(
        map['developerPortalUri'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        pulumi.decodeString,
      ),
    );
  }
}
