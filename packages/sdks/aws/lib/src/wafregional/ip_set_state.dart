// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_set_ip_set_descriptor.dart';

/// Input properties used for looking up and filtering IpSet resources.
class const IpSetState({
  /// ARN of the WAF IPSet.
  final pulumi.Input<String?>? arn,

  /// One or more pairs specifying the IP address type (IPV4 or IPV6) and the IP address range (in CIDR notation) from which web requests originate. See `ipSetDescriptor` Block below for details.
  final pulumi.Input<List<IpSetIpSetDescriptor>?>? ipSetDescriptors,

  /// Name or description of the IPSet.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'ipSetDescriptors':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpSetIpSetDescriptor>,
            List<Map<String, dynamic>>
          >(
            ipSetDescriptors,
            (value) =>
                pulumi.Input.encodeList<
                  IpSetIpSetDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ipSetDescriptors: pulumi.decodeOptionalInput(
        map['ipSetDescriptors'],
        (value) => pulumi.decodeObjectList(value, IpSetIpSetDescriptor.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
