// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_domain_interface_addresses_get_domain_interface_addresses_args_doc}
/// Arguments for getDomainInterfaceAddresses.
/// {@endtemplate}
/// {@macro pulumi_index_get_domain_interface_addresses_get_domain_interface_addresses_args_doc}
class const GetDomainInterfaceAddressesArgs({
  /// Domain UUID or name to query. Use `libvirt_domain.example.id` or `libvirt_domain.example.name` to reference a managed domain.
  required final pulumi.Input<String> domain,

  /// Source to query for IP addresses:
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain, 'source': ?source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
