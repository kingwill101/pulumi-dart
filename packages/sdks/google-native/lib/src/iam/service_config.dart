// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a service.
class const ServiceConfig({
  /// Optional. Domain name of the service. Example: console.cloud.google
  final pulumi.Input<String?>? domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': ?domain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
    );
  }
}
