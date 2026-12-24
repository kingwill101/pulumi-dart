// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlOrganizationIntelligenceConfigEffectiveIntelligenceConfig({
  /// The 'StorageIntelligence' edition that is applicable for the resource.
  required final pulumi.Input<String> effectiveEdition,

  /// The Intelligence config resource that is applied for the target resource.
  required final pulumi.Input<String> intelligenceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveEdition': effectiveEdition,
      'intelligenceConfig': intelligenceConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveEdition: pulumi.decodeInput(
        map['effectiveEdition'],
        pulumi.decodeString,
      ),
      intelligenceConfig: pulumi.decodeInput(
        map['intelligenceConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
