// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig({
  /// (Output)
  /// The `StorageIntelligence` edition that is applicable for the resource.
  final pulumi.Input<String?>? effectiveEdition,

  /// (Output)
  /// The Intelligence config resource that is applied for the target resource.
  final pulumi.Input<String?>? intelligenceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveEdition': ?effectiveEdition,
      'intelligenceConfig': ?intelligenceConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveEdition: pulumi.decodeOptionalInput(
        map['effectiveEdition'],
        pulumi.decodeString,
      ),
      intelligenceConfig: pulumi.decodeOptionalInput(
        map['intelligenceConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
