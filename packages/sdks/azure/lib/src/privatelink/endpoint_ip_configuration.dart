// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointIpConfiguration({
  /// Specifies the member name this IP address applies to. If it is not specified, it will use the value of `subresourceName`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `memberName` will be required and will not take the value of `subresourceName` in the next major version.
  final pulumi.Input<String?>? memberName,

  /// Specifies the Name of the IP Configuration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies the static IP address within the private endpoint's subnet to be used. Changing this forces a new resource to be created.
  required final pulumi.Input<String> privateIpAddress,

  /// Specifies the subresource this IP address applies to. `subresourceNames` corresponds to `groupId`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subresourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberName': ?memberName,
      'name': name,
      'privateIpAddress': privateIpAddress,
      'subresourceName': ?subresourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberName: pulumi.decodeOptionalInput(
        map['memberName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      subresourceName: pulumi.decodeOptionalInput(
        map['subresourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
