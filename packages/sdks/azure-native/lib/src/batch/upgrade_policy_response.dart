// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_osupgrade_policy_response.dart';
import 'rolling_upgrade_policy_response.dart';

/// Describes an upgrade policy - automatic, manual, or rolling.
class const UpgradePolicyResponse({
  /// The configuration parameters used for performing automatic OS upgrade.
  final pulumi.Input<AutomaticOSUpgradePolicyResponse?>?
  automaticOSUpgradePolicy,

  /// Specifies the mode of an upgrade to virtual machines in the scale set.&lt;br /&gt;&lt;br /&gt; Possible values are:&lt;br /&gt;&lt;br /&gt; **Manual** - You  control the application of updates to virtual machines in the scale set. You do this by using the manualUpgrade action.&lt;br /&gt;&lt;br /&gt; **Automatic** - All virtual machines in the scale set are automatically updated at the same time.&lt;br /&gt;&lt;br /&gt; **Rolling** - Scale set performs updates in batches with an optional pause time in between.
  required final pulumi.Input<String> mode,

  /// The configuration parameters used while performing a rolling upgrade.
  final pulumi.Input<RollingUpgradePolicyResponse?>? rollingUpgradePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticOSUpgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticOSUpgradePolicyResponse,
            Map<String, dynamic>
          >(automaticOSUpgradePolicy, (value) => value.toMap()),
      'mode': mode,
      'rollingUpgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RollingUpgradePolicyResponse,
            Map<String, dynamic>
          >(rollingUpgradePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticOSUpgradePolicy: pulumi.decodeOptionalObjectInput(
        map['automaticOSUpgradePolicy'],
        AutomaticOSUpgradePolicyResponse.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      rollingUpgradePolicy: pulumi.decodeOptionalObjectInput(
        map['rollingUpgradePolicy'],
        RollingUpgradePolicyResponse.fromMap,
      ),
    );
  }
}
