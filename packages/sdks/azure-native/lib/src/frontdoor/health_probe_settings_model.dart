// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Load balancing settings for a backend pool
class HealthProbeSettingsModel {
  /// Whether to enable health probes to be made against backends defined under backendPools. Health probes can only be disabled if there is a single enabled backend in single enabled backend pool.
  final pulumi.Input<dynamic>? enabledState;

  /// Configures which HTTP method to use to probe the backends defined under backendPools.
  final pulumi.Input<dynamic>? healthProbeMethod;

  /// Resource ID.
  final pulumi.Input<String?>? id;

  /// The number of seconds between health probes.
  final pulumi.Input<int?>? intervalInSeconds;

  /// Resource name.
  final pulumi.Input<String?>? name;

  /// The path to use for the health probe. Default is /
  final pulumi.Input<String?>? path;

  /// Protocol scheme to use for this probe
  final pulumi.Input<dynamic>? protocol;

  /// Creates a new [HealthProbeSettingsModel].
  /// [enabledState] Whether to enable health probes to be made against backends defined under backendPools. Health probes can only be disabled if there is a single enabled backend in single enabled backend pool.
  /// [healthProbeMethod] Configures which HTTP method to use to probe the backends defined under backendPools.
  /// [id] Resource ID.
  /// [intervalInSeconds] The number of seconds between health probes.
  /// [name] Resource name.
  /// [path] The path to use for the health probe. Default is /
  /// [protocol] Protocol scheme to use for this probe
  new({
    this.enabledState,
    pulumi.Input<dynamic>? healthProbeMethod,
    this.id,
    this.intervalInSeconds,
    this.name,
    this.path,
    this.protocol,
  }) : healthProbeMethod = healthProbeMethod ?? pulumi.Input.fromValue('HEAD');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledState': ?enabledState,
      'healthProbeMethod': ?healthProbeMethod,
      'id': ?id,
      'intervalInSeconds': ?intervalInSeconds,
      'name': ?name,
      'path': ?path,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      healthProbeMethod: pulumi.decodeOptionalInput(
        map['healthProbeMethod'],
        (value) => value,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
    );
  }
}
