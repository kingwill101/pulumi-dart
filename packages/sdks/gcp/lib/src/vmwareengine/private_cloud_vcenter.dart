// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateCloudVcenter({
  /// Fully qualified domain name of the appliance.
  final pulumi.Input<String?>? fqdn,

  /// Internal IP address of the appliance.
  final pulumi.Input<String?>? internalIp,

  /// State of the appliance.
  /// Possible values are: `ACTIVE`, `CREATING`.
  final pulumi.Input<String?>? state,

  /// Version of the appliance.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'internalIp': ?internalIp,
      'state': ?state,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      internalIp: pulumi.decodeOptionalInput(
        map['internalIp'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
