// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_tag.dart';

/// The public IP address configuration of the network interface.
class IpConfigurationPublicIPAddressConfiguration {
  /// Specifies the list of IP tags associated with the public IP address.
  final pulumi.Input<List<IpTag>?>? ipTags;

  /// Name of the network interface.
  final pulumi.Input<String> name;

  /// Specifies whether the IP configuration's public IP is IPv4 or IPv6. Default is IPv4.
  final pulumi.Input<dynamic>? publicIPAddressVersion;

  /// Creates a new [IpConfigurationPublicIPAddressConfiguration].
  /// [ipTags] Specifies the list of IP tags associated with the public IP address.
  /// [name] Name of the network interface.
  /// [publicIPAddressVersion] Specifies whether the IP configuration's public IP is IPv4 or IPv6. Default is IPv4.
  new({
    this.ipTags,
    required this.name,
    pulumi.Input<dynamic>? publicIPAddressVersion,
  }) : publicIPAddressVersion =
           publicIPAddressVersion ?? pulumi.Input.fromValue('IPv4');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpTag>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) => pulumi.Input.encodeList<IpTag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': name,
      'publicIPAddressVersion': ?publicIPAddressVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTag.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        (value) => value,
      ),
    );
  }
}
