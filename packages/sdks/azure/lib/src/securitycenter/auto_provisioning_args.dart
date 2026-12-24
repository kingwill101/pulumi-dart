// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_auto_provisioning_auto_provisioning_args_doc}
/// The set of arguments for AutoProvisioning.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_auto_provisioning_auto_provisioning_args_doc}
class const AutoProvisioningArgs({
  /// Should the security agent be automatically provisioned on Virtual Machines in this subscription? Possible values are `On` (to install the security agent automatically, if it's missing) or `Off` (to not install the security agent automatically).
  required final pulumi.Input<String> autoProvision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoProvision': autoProvision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvision: pulumi.decodeInput(
        map['autoProvision'],
        pulumi.decodeString,
      ),
    );
  }
}
