// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_rng_backend_egd.dart';

class const DomainDevicesRngBackend({
  /// Specifies that the random number generator source is built-in to the system.
  final pulumi.Input<bool?>? builtIn,

  /// Configures the Entropy Gathering Daemon (EGD) as the backend for the random number generator.
  final pulumi.Input<DomainDevicesRngBackendEgd?>? egd,

  /// Configures the random number generator backend used for providing randomness.
  final pulumi.Input<String?>? random,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtIn': ?builtIn,
      'egd':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackendEgd,
            Map<String, dynamic>
          >(egd, (value) => value.toMap()),
      'random': ?random,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtIn: pulumi.decodeOptionalInput(map['builtIn'], pulumi.decodeBool),
      egd: pulumi.decodeOptionalObjectInput(
        map['egd'],
        DomainDevicesRngBackendEgd.fromMap,
      ),
      random: pulumi.decodeOptionalInput(map['random'], pulumi.decodeString),
    );
  }
}
