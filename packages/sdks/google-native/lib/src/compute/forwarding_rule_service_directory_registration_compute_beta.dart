// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the auto-registration of the Forwarding Rule to Service Directory. The region and project of the Service Directory resource generated from this registration will be the same as this Forwarding Rule.
class const ForwardingRuleServiceDirectoryRegistrationComputeBeta({
  /// Service Directory namespace to register the forwarding rule under.
  final pulumi.Input<String?>? namespace,

  /// Service Directory service to register the forwarding rule under.
  final pulumi.Input<String?>? service,

  /// [Optional] Service Directory region to register this global forwarding rule under. Default to "us-central1". Only used for PSC for Google APIs. All PSC for Google APIs Forwarding Rules on the same network should use the same Service Directory region.
  final pulumi.Input<String?>? serviceDirectoryRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespace': ?namespace,
      'service': ?service,
      'serviceDirectoryRegion': ?serviceDirectoryRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceDirectoryRegion: pulumi.decodeOptionalInput(
        map['serviceDirectoryRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
