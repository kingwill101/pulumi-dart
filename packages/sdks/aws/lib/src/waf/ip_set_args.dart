// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_set_ip_set_descriptor.dart';

/// {@template pulumi_waf_ip_set_ip_set_args_doc}
/// The set of arguments for IpSet.
/// {@endtemplate}
/// {@macro pulumi_waf_ip_set_ip_set_args_doc}
class const IpSetArgs({
  /// One or more pairs specifying the IP address type (IPV4 or IPV6) and the IP address range (in CIDR format) from which web requests originate. See `ipSetDescriptors` Block below for details.
  final pulumi.Input<List<IpSetIpSetDescriptor>?>? ipSetDescriptors,

  /// Name or description of the IPSet.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSetDescriptors: pulumi.decodeOptionalInput(
        map['ipSetDescriptors'],
        (value) => pulumi.decodeObjectList(value, IpSetIpSetDescriptor.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
