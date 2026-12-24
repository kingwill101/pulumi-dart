// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MembershipPaymentConfigurationQueryCompute({
  /// Indicates whether the collaboration member has accepted to pay for query compute costs.
  required final pulumi.Input<bool> isResponsible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isResponsible': isResponsible};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isResponsible: pulumi.decodeInput(
        map['isResponsible'],
        pulumi.decodeBool,
      ),
    );
  }
}
