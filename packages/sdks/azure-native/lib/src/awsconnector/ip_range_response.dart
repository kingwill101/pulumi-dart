// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of IpRange
class const IpRangeResponse({
  /// &lt;p&gt;The IPv4 address range. You can either specify a CIDR block or a source security group, not both. To specify a single IPv4 address, use the /32 prefix length.&lt;/p&gt;
  final pulumi.Input<String?>? cidrIp,

  /// &lt;p&gt;A description for the security group rule that references this IPv4 address range.&lt;/p&gt; &lt;p&gt;Constraints: Up to 255 characters in length. Allowed characters are a-z, A-Z, 0-9, spaces, and ._-:/()#,@[]+=&amp;;{}!$*&lt;/p&gt;
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidrIp': ?cidrIp, 'description': ?description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrIp: pulumi.decodeOptionalInput(map['cidrIp'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
