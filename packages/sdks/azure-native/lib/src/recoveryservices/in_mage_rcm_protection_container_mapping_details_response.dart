// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcm provider specific container mapping details.
class const InMageRcmProtectionContainerMappingDetailsResponse({
  /// A value indicating whether the flag for enable agent auto upgrade.
  required final pulumi.Input<String> enableAgentAutoUpgrade,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'InMageRcm'.
  required final pulumi.Input<String> instanceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableAgentAutoUpgrade': enableAgentAutoUpgrade,
      'instanceType': instanceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableAgentAutoUpgrade: pulumi.decodeInput(
        map['enableAgentAutoUpgrade'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
    );
  }
}
