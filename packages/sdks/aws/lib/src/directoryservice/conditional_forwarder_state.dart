// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ConditionalForwarder resources.
class const ConditionalForwarderState({
  /// ID of directory.
  final pulumi.Input<String?>? directoryId,

  /// A list of forwarder IP addresses.
  final pulumi.Input<List<String>?>? dnsIps,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The fully qualified domain name of the remote domain for which forwarders will be used.
  final pulumi.Input<String?>? remoteDomainName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': ?directoryId,
      'dnsIps': ?dnsIps,
      'region': ?region,
      'remoteDomainName': ?remoteDomainName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      dnsIps: pulumi.decodeOptionalInput(
        map['dnsIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteDomainName: pulumi.decodeOptionalInput(
        map['remoteDomainName'],
        pulumi.decodeString,
      ),
    );
  }
}
