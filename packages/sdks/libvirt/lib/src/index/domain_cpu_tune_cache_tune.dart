// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_tune_cache_tune_cach.dart';
import 'domain_cpu_tune_cache_tune_monitor.dart';

class const DomainCpuTuneCacheTune({
  /// Configures the cache-related tuning parameters for the domain's CPU.
  final pulumi.Input<List<DomainCpuTuneCacheTuneCach>?>? caches,

  /// Sets the identifier for the overall cache tuning configuration related to the CPUs.
  final pulumi.Input<String?>? id,

  /// Specifies monitoring options for observing the effectiveness of cache tuning.
  final pulumi.Input<List<DomainCpuTuneCacheTuneMonitor>?>? monitors,

  /// Configures the virtual CPUs associated with cache tuning, determining which CPUs are affected by the cache settings.
  final pulumi.Input<String?>? vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caches':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneCacheTuneCach>,
            List<Map<String, dynamic>>
          >(
            caches,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneCacheTuneCach,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'monitors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuTuneCacheTuneMonitor>,
            List<Map<String, dynamic>>
          >(
            monitors,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuTuneCacheTuneMonitor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpus': ?vcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caches: pulumi.decodeOptionalInput(
        map['caches'],
        (value) =>
            pulumi.decodeObjectList(value, DomainCpuTuneCacheTuneCach.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuTuneCacheTuneMonitor.fromMap,
        ),
      ),
      vcpus: pulumi.decodeOptionalInput(map['vcpus'], pulumi.decodeString),
    );
  }
}
