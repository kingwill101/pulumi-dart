// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesXenPassthrough({
  /// Sets the mode of the passthrough feature, which affects how devices are exposed to the guest.
  final pulumi.Input<String?>? mode,

  /// Configures the state of the passthrough feature, indicating its activation status.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
