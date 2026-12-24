// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_v1_get_logging_server_args_doc}
/// Arguments for getLoggingServer.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_v1_get_logging_server_args_doc}
class const GetLoggingServerArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> loggingServerId,
  required final pulumi.Input<String> privateCloudId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'loggingServerId': loggingServerId,
      'privateCloudId': privateCloudId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      loggingServerId: pulumi.decodeInput(
        map['loggingServerId'],
        pulumi.decodeString,
      ),
      privateCloudId: pulumi.decodeInput(
        map['privateCloudId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
