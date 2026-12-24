// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainVcpusVcpus({
  /// Specifies whether the virtual CPU is enabled or disabled, controlling its operational status in the VM.
  final pulumi.Input<String?>? enabled,

  /// Configures whether the virtual CPU can be added or removed while the domain is running, allowing for dynamic resource management.
  final pulumi.Input<String?>? hotpluggable,

  /// Identifies the virtual CPU by an integer ID, serving as a unique identifier within the domain configuration.
  final pulumi.Input<double?>? id,

  /// Sets the order of the virtual CPUs, determining the significance of each vCPU's placement in relation to others.
  final pulumi.Input<double?>? order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'hotpluggable': ?hotpluggable,
      'id': ?id,
      'order': ?order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      hotpluggable: pulumi.decodeOptionalInput(
        map['hotpluggable'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeNumber),
    );
  }
}
