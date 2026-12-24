// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointClientRouteEnforcementOptions({
  /// Enable or disable Client Route Enforcement. The default is `false` (not enabled).
  final pulumi.Input<bool?>? enforced,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforced': ?enforced};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforced: pulumi.decodeOptionalInput(map['enforced'], pulumi.decodeBool),
    );
  }
}
