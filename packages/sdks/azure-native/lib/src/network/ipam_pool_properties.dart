// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of IpamPool resource properties which are specific to the Pool resource.
class const IpamPoolProperties({
  /// List of IP address prefixes of the resource.
  required final pulumi.Input<List<String>> addressPrefixes,
  final pulumi.Input<String?>? description,

  /// String representing a friendly name for the resource.
  final pulumi.Input<String?>? displayName,

  /// String representing parent IpamPool resource name. If empty the IpamPool will be a root pool.
  final pulumi.Input<String?>? parentPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': addressPrefixes,
      'description': ?description,
      'displayName': ?displayName,
      'parentPoolName': ?parentPoolName,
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
      parentPoolName: pulumi.decodeOptionalInput(
        map['parentPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
