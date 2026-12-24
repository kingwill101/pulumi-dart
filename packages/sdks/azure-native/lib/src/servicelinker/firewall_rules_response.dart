// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target service's firewall rules. to allow connections from source service.
class const FirewallRulesResponse({
  /// Allow Azure services to access the target service if true.
  final pulumi.Input<String?>? azureServices,

  /// Allow caller client IP to access the target service if true. the property is used when connecting local application to target service.
  final pulumi.Input<String?>? callerClientIP,

  /// This value specifies the set of IP addresses or IP address ranges in CIDR form to be included as the allowed list of client IPs for a given database account.
  final pulumi.Input<List<String>?>? ipRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureServices': ?azureServices,
      'callerClientIP': ?callerClientIP,
      'ipRanges': ?ipRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureServices: pulumi.decodeOptionalInput(
        map['azureServices'],
        pulumi.decodeString,
      ),
      callerClientIP: pulumi.decodeOptionalInput(
        map['callerClientIP'],
        pulumi.decodeString,
      ),
      ipRanges: pulumi.decodeOptionalInput(
        map['ipRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
