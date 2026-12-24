// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicenetworking_get_peered_dns_domain_get_peered_dns_domain_args_doc}
/// Arguments for getPeeredDnsDomain.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_get_peered_dns_domain_get_peered_dns_domain_args_doc}
class const GetPeeredDnsDomainArgs({
  final pulumi.Input<String?>? deletionPolicy,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> network,
  required final pulumi.Input<String> project,
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'name': name,
      'network': network,
      'project': project,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
