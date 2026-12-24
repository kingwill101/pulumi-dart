// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Domain resources.
class const DomainState({
  /// The uniform resource name of the domain
  final pulumi.Input<String?>? domainUrn,

  /// The IP address of the domain. If specified, this IP
  /// is used to created an initial A record for the domain.
  final pulumi.Input<String?>? ipAddress,

  /// The name of the domain
  final pulumi.Input<String?>? name,

  /// The TTL value of the domain
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainUrn': ?domainUrn,
      'ipAddress': ?ipAddress,
      'name': ?name,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUrn: pulumi.decodeOptionalInput(
        map['domainUrn'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
