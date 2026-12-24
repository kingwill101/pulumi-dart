// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AutoProvisioning resources.
class const AutoProvisioningState({
  /// Should the security agent be automatically provisioned on Virtual Machines in this subscription? Possible values are `On` (to install the security agent automatically, if it's missing) or `Off` (to not install the security agent automatically).
  final pulumi.Input<String?>? autoProvision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoProvision': ?autoProvision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvision: pulumi.decodeOptionalInput(
        map['autoProvision'],
        pulumi.decodeString,
      ),
    );
  }
}
