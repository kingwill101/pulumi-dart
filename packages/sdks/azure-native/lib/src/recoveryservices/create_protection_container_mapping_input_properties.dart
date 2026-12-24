// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure pairing input properties.
class const CreateProtectionContainerMappingInputProperties({
  /// Applicable policy.
  final pulumi.Input<String?>? policyId,

  /// Provider specific input for pairing.
  final pulumi.Input<dynamic>? providerSpecificInput,

  /// The target unique protection container name.
  final pulumi.Input<String?>? targetProtectionContainerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyId': ?policyId,
      'providerSpecificInput': ?providerSpecificInput,
      'targetProtectionContainerId': ?targetProtectionContainerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      providerSpecificInput: pulumi.decodeOptionalInput(
        map['providerSpecificInput'],
        (value) => value,
      ),
      targetProtectionContainerId: pulumi.decodeOptionalInput(
        map['targetProtectionContainerId'],
        pulumi.decodeString,
      ),
    );
  }
}
