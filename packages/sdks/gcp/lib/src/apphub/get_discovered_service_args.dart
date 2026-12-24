// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apphub_get_discovered_service_get_discovered_service_args_doc}
/// Arguments for getDiscoveredService.
/// {@endtemplate}
/// {@macro pulumi_apphub_get_discovered_service_get_discovered_service_args_doc}
class const GetDiscoveredServiceArgs({
  /// The location of the discovered service.
  required final pulumi.Input<String> location,

  /// The host project of the discovered service.
  final pulumi.Input<String?>? project,

  /// The uri of the service.
  required final pulumi.Input<String> serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'serviceUri': serviceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
    );
  }
}
