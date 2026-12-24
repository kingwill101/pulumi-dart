// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGlobalForwardingRuleServiceDirectoryRegistration({
  /// Service Directory namespace to register the forwarding rule under.
  required final pulumi.Input<String> namespace,

  /// [Optional] Service Directory region to register this global forwarding rule under.
  /// Default to "us-central1". Only used for PSC for Google APIs. All PSC for
  /// Google APIs Forwarding Rules on the same network should use the same Service
  /// Directory region.
  required final pulumi.Input<String> serviceDirectoryRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespace': namespace,
      'serviceDirectoryRegion': serviceDirectoryRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      serviceDirectoryRegion: pulumi.decodeInput(
        map['serviceDirectoryRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
