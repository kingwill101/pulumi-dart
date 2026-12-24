// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ssl configuration for scoring
class const SslConfigurationResponse({
  /// Cert data
  final pulumi.Input<String?>? cert,

  /// CNAME of the cert
  final pulumi.Input<String?>? cname,

  /// Key data
  final pulumi.Input<String?>? key,

  /// Leaf domain label of public endpoint
  final pulumi.Input<String?>? leafDomainLabel,

  /// Indicates whether to overwrite existing domain label.
  final pulumi.Input<bool?>? overwriteExistingDomain,

  /// Enable or disable ssl for scoring
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cert': ?cert,
      'cname': ?cname,
      'key': ?key,
      'leafDomainLabel': ?leafDomainLabel,
      'overwriteExistingDomain': ?overwriteExistingDomain,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeOptionalInput(map['cert'], pulumi.decodeString),
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      leafDomainLabel: pulumi.decodeOptionalInput(
        map['leafDomainLabel'],
        pulumi.decodeString,
      ),
      overwriteExistingDomain: pulumi.decodeOptionalInput(
        map['overwriteExistingDomain'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
