// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_vm_extension_policy_instance_selector_label_selector.dart';

class const ZoneVmExtensionPolicyInstanceSelector({
  /// LabelSelector matches VM labels.
  /// Structure is documented below.
  final pulumi.Input<ZoneVmExtensionPolicyInstanceSelectorLabelSelector?>?
  labelSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneVmExtensionPolicyInstanceSelectorLabelSelector,
            Map<String, dynamic>
          >(labelSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeOptionalObjectInput(
        map['labelSelector'],
        ZoneVmExtensionPolicyInstanceSelectorLabelSelector.fromMap,
      ),
    );
  }
}
