// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy creation properties.
class const CreatePolicyInputProperties({
  /// The ReplicationProviderSettings.
  final pulumi.Input<dynamic>? providerSpecificInput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'providerSpecificInput': ?providerSpecificInput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerSpecificInput: pulumi.decodeOptionalInput(
        map['providerSpecificInput'],
        (value) => value,
      ),
    );
  }
}
