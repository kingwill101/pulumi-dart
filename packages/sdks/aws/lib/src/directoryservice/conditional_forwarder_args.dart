// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservice_conditional_forwarder_conditional_forwarder_args_doc}
/// The set of arguments for ConditionalForwarder.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_conditional_forwarder_conditional_forwarder_args_doc}
class const ConditionalForwarderArgs({
  /// ID of directory.
  required final pulumi.Input<String> directoryId,

  /// A list of forwarder IP addresses.
  required final pulumi.Input<List<String>> dnsIps,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The fully qualified domain name of the remote domain for which forwarders will be used.
  required final pulumi.Input<String> remoteDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': directoryId,
      'dnsIps': dnsIps,
      'region': ?region,
      'remoteDomainName': remoteDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      dnsIps: pulumi.decodeInput(
        map['dnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteDomainName: pulumi.decodeInput(
        map['remoteDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
