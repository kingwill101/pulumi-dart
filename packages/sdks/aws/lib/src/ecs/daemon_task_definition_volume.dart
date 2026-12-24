// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_task_definition_volume_host.dart';

class const DaemonTaskDefinitionVolume({
  /// Configuration for a host volume. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionVolumeHost>?>? hosts,

  /// Name of the volume. This name is referenced in the `sourceVolume` parameter of container definition in the `mountPoints` section.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionVolumeHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionVolumeHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionVolumeHost.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
