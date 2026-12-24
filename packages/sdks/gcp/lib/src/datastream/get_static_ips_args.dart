// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datastream_get_static_ips_get_static_ips_args_doc}
/// Arguments for getStaticIps.
/// {@endtemplate}
/// {@macro pulumi_datastream_get_static_ips_get_static_ips_args_doc}
class const GetStaticIpsArgs({
  /// The location to list Datastream IPs for. For example: `us-east1`.
  required final pulumi.Input<String> location,

  /// Project from which to list static IP addresses. Defaults to project declared in the provider.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
