// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionSecurityPolicyUserDefinedField({
  /// The base relative to which 'offset' is measured. Possible values are:
  /// - IPV4: Points to the beginning of the IPv4 header.
  /// - IPV6: Points to the beginning of the IPv6 header.
  /// - TCP: Points to the beginning of the TCP header, skipping over any IPv4 options or IPv6 extension headers. Not present for non-first fragments.
  /// - UDP: Points to the beginning of the UDP header, skipping over any IPv4 options or IPv6 extension headers. Not present for non-first fragments. Possible values: ["IPV4", "IPV6", "TCP", "UDP"]
  required final pulumi.Input<String> base,

  /// If specified, apply this mask (bitwise AND) to the field to ignore bits before matching.
  /// Encoded as a hexadecimal number (starting with "0x").
  /// The last byte of the field (in network byte order) corresponds to the least significant byte of the mask.
  required final pulumi.Input<String> mask,

  /// The name of the Region Security Policy.
  required final pulumi.Input<String> name,

  /// Offset of the first byte of the field (in network byte order) relative to 'base'.
  required final pulumi.Input<int> offset,

  /// Size of the field in bytes. Valid values: 1-4.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base': base,
      'mask': mask,
      'name': name,
      'offset': offset,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base: pulumi.decodeInput(map['base'], pulumi.decodeString),
      mask: pulumi.decodeInput(map['mask'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      offset: pulumi.decodeInput(map['offset'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
