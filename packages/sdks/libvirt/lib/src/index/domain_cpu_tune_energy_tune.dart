// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_tune_energy_tune_monitor.dart';

class const DomainCpuTuneEnergyTune({
  final pulumi.Input<String?>? id,
  final pulumi.Input<List<DomainCpuTuneEnergyTuneMonitor>?>? monitors,
  required final pulumi.Input<String> vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'monitors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneEnergyTuneMonitor>,
            List<Map<String, dynamic>>
          >(
            monitors,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneEnergyTuneMonitor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpus': vcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuTuneEnergyTuneMonitor.fromMap,
        ),
      ),
      vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeString),
    );
  }
}
