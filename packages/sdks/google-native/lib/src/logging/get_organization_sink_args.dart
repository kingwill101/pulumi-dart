// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_organization_sink_args_doc}
/// Arguments for getOrganizationSink.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_organization_sink_args_doc}
class const GetOrganizationSinkArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> sinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'sinkId': sinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      sinkId: pulumi.decodeInput(map['sinkId'], pulumi.decodeString),
    );
  }
}
