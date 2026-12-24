// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_cache.dart';
import 'domain_cpu_feature.dart';
import 'domain_cpu_max_phys_addr.dart';
import 'domain_cpu_numa.dart';
import 'domain_cpu_topology.dart';

class const DomainCpu({
  /// Sets caching parameters for the domain's CPU, affecting performance characteristics.
  final pulumi.Input<DomainCpuCache?>? cache,

  /// Indicates whether to perform additional checks on the CPU model and features.
  final pulumi.Input<String?>? check,

  /// Lists deprecated CPU features that should not be used in the domain configuration.
  final pulumi.Input<String?>? deprecatedFeatures,

  /// Defines specific CPU features that can be enabled or disabled for the domain.
  final pulumi.Input<List<DomainCpuFeature>?>? features,

  /// Configures CPU model matching options to optimize performance and compatibility.
  final pulumi.Input<String?>? match,

  /// Specifies the maximum physical address space size accessible to the domain.
  final pulumi.Input<DomainCpuMaxPhysAddr?>? maxPhysAddr,

  /// Configures whether the CPU settings can be changed while the domain is running.
  final pulumi.Input<bool?>? migratable,

  /// Defines the operational mode for the CPU configuration, affecting virtualization behavior.
  final pulumi.Input<String?>? mode,

  /// Specifies the CPU model used by the domain, influencing its performance characteristics.
  final pulumi.Input<String?>? model,

  /// Sets the CPU model fallback configurations in case the specified model is unavailable.
  final pulumi.Input<String?>? modelFallback,

  /// Determines the vendor ID for the CPU model, affecting compatibility.
  final pulumi.Input<String?>? modelVendorId,

  /// Configures NUMA (Non-Uniform Memory Access) settings for balancing memory allocation.
  final pulumi.Input<DomainCpuNuma?>? numa,

  /// Configures the CPU topology for the domain, specifying the physical arrangement of CPUs.
  final pulumi.Input<DomainCpuTopology?>? topology,

  /// Specifies the vendor name of the CPU model being used for the domain.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'check': ?check,
      'deprecatedFeatures': ?deprecatedFeatures,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuFeature>,
            List<Map<String, dynamic>>
          >(
            features,
            (value) =>
                pulumi.Input.encodeList<DomainCpuFeature, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'match': ?match,
      'maxPhysAddr':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuMaxPhysAddr,
            Map<String, dynamic>
          >(maxPhysAddr, (value) => value.toMap()),
      'migratable': ?migratable,
      'mode': ?mode,
      'model': ?model,
      'modelFallback': ?modelFallback,
      'modelVendorId': ?modelVendorId,
      'numa':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuNuma,
            Map<String, dynamic>
          >(numa, (value) => value.toMap()),
      'topology':
          ?pulumi.Input.mapOptionalInputValue<
            DomainCpuTopology,
            Map<String, dynamic>
          >(topology, (value) => value.toMap()),
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        DomainCpuCache.fromMap,
      ),
      check: pulumi.decodeOptionalInput(map['check'], pulumi.decodeString),
      deprecatedFeatures: pulumi.decodeOptionalInput(
        map['deprecatedFeatures'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeObjectList(value, DomainCpuFeature.fromMap),
      ),
      match: pulumi.decodeOptionalInput(map['match'], pulumi.decodeString),
      maxPhysAddr: pulumi.decodeOptionalObjectInput(
        map['maxPhysAddr'],
        DomainCpuMaxPhysAddr.fromMap,
      ),
      migratable: pulumi.decodeOptionalInput(
        map['migratable'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      modelFallback: pulumi.decodeOptionalInput(
        map['modelFallback'],
        pulumi.decodeString,
      ),
      modelVendorId: pulumi.decodeOptionalInput(
        map['modelVendorId'],
        pulumi.decodeString,
      ),
      numa: pulumi.decodeOptionalObjectInput(
        map['numa'],
        DomainCpuNuma.fromMap,
      ),
      topology: pulumi.decodeOptionalObjectInput(
        map['topology'],
        DomainCpuTopology.fromMap,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
