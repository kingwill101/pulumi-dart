// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_per_instance_config_preserved_state_internal_ip_ip_address.dart';

class const RegionPerInstanceConfigPreservedStateInternalIp({
  /// These stateful IPs will never be released during autohealing, update or VM instance recreate operations. This flag is used to configure if the IP reservation should be deleted after it is no longer used by the group, e.g. when the given instance or the whole group is deleted.
  /// Default value is `NEVER`.
  /// Possible values are: `NEVER`, `ON_PERMANENT_INSTANCE_DELETION`.
  final pulumi.Input<String?>? autoDelete,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> interfaceName,

  /// Ip address representation
  /// Structure is documented below.
  final pulumi.Input<RegionPerInstanceConfigPreservedStateInternalIpIpAddress?>?
  ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': ?autoDelete,
      'interfaceName': interfaceName,
      'ipAddress':
          ?pulumi.Input.mapOptionalInputValue<
            RegionPerInstanceConfigPreservedStateInternalIpIpAddress,
            Map<String, dynamic>
          >(ipAddress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeOptionalInput(
        map['autoDelete'],
        pulumi.decodeString,
      ),
      interfaceName: pulumi.decodeInput(
        map['interfaceName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalObjectInput(
        map['ipAddress'],
        RegionPerInstanceConfigPreservedStateInternalIpIpAddress.fromMap,
      ),
    );
  }
}
