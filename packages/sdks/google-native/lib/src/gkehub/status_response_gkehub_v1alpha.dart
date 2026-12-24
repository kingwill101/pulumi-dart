// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status specifies state for the subcomponent.
class const StatusResponseGkehubV1alpha({
  /// Code specifies AppDevExperienceFeature's subcomponent ready state.
  required final pulumi.Input<String> code,

  /// Description is populated if Code is Failed, explaining why it has failed.
  required final pulumi.Input<String> description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'description': description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
    );
  }
}
