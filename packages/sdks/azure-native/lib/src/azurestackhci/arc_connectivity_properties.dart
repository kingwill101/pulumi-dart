// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_configuration.dart';

/// Connectivity related configuration required by arc server.
class const ArcConnectivityProperties({
  /// True indicates ARC connectivity is enabled
  final pulumi.Input<bool?>? enabled,

  /// Service configurations associated with the connectivity resource. They are only processed by the server if 'enabled' property is set to 'true'.
  final pulumi.Input<List<ServiceConfiguration>?>? serviceConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'serviceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceConfiguration>,
            List<Map<String, dynamic>>
          >(
            serviceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      serviceConfigurations: pulumi.decodeOptionalInput(
        map['serviceConfigurations'],
        (value) => pulumi.decodeObjectList(value, ServiceConfiguration.fromMap),
      ),
    );
  }
}
