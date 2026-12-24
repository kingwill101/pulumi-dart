// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of IpamPool resource properties which are specific to the Pool resource.
class const IpamPoolPropertiesResponse({
  /// List of IP address prefixes of the resource.
  required final pulumi.Input<List<String>> addressPrefixes,
  final pulumi.Input<String?>? description,

  /// String representing a friendly name for the resource.
  final pulumi.Input<String?>? displayName,

  /// List of IP address type for the IpamPool.
  required final pulumi.Input<List<String>> ipAddressType,

  /// String representing parent IpamPool resource name. If empty the IpamPool will be a root pool.
  final pulumi.Input<String?>? parentPoolName,

  /// Provisioning states of a resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'description': ?description,
      'displayName': ?displayName,
      'ipAddressType': ipAddressType,
      'parentPoolName': ?parentPoolName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parentPoolName: pulumi.decodeOptionalInput(
        map['parentPoolName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
