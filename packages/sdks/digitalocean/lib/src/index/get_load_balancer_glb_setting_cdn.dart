// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerGlbSettingCdn({
  /// cache enable flag
  required final pulumi.Input<bool> isEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isEnabled': isEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
    );
  }
}
