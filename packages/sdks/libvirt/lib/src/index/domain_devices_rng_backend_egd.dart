// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_rng_backend_egd_protocol.dart';
import 'domain_devices_rng_backend_egd_source.dart';

class const DomainDevicesRngBackendEgd({
  /// Sets the protocol type for the EGD backend.
  final pulumi.Input<DomainDevicesRngBackendEgdProtocol?>? protocol,

  /// Defines the source settings for the EGD backend.
  final pulumi.Input<DomainDevicesRngBackendEgdSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackendEgdProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackendEgdSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        DomainDevicesRngBackendEgdProtocol.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesRngBackendEgdSource.fromMap,
      ),
    );
  }
}
