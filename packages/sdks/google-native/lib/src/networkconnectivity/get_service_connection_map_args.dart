// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1_get_service_connection_map_args_doc}
/// Arguments for getServiceConnectionMap.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1_get_service_connection_map_args_doc}
class const GetServiceConnectionMapArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> serviceConnectionMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'serviceConnectionMapId': serviceConnectionMapId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceConnectionMapId: pulumi.decodeInput(
        map['serviceConnectionMapId'],
        pulumi.decodeString,
      ),
    );
  }
}
