// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_vm_extension_policy_instance_selector_label_selector.dart';

class const GlobalVmExtensionPolicyInstanceSelector({
  /// LabelSelector matches VM labels.
  /// Structure is documented below.
  final pulumi.Input<GlobalVmExtensionPolicyInstanceSelectorLabelSelector?>?
  labelSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            GlobalVmExtensionPolicyInstanceSelectorLabelSelector,
            Map<String, dynamic>
          >(labelSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSelector: pulumi.decodeOptionalObjectInput(
        map['labelSelector'],
        GlobalVmExtensionPolicyInstanceSelectorLabelSelector.fromMap,
      ),
    );
  }
}
