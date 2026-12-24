// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupWarmPoolInstanceReusePolicy({
  /// Whether instances in the Auto Scaling group can be returned to the warm pool on scale in.
  final pulumi.Input<bool?>? reuseOnScaleIn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'reuseOnScaleIn': ?reuseOnScaleIn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reuseOnScaleIn: pulumi.decodeOptionalInput(
        map['reuseOnScaleIn'],
        pulumi.decodeBool,
      ),
    );
  }
}
