// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Diagnostics settings for Geneva.
class const AzureInternalMonitoringPipelineSinkDescriptionResponse({
  /// Azure Internal monitoring pipeline account.
  final pulumi.Input<String?>? accountName,

  /// Azure Internal monitoring pipeline autokey associated with the certificate.
  final pulumi.Input<String?>? autoKeyConfigUrl,

  /// A description of the sink.
  final pulumi.Input<String?>? description,

  /// Azure Internal monitoring agent fluentd configuration.
  final pulumi.Input<dynamic>? fluentdConfigUrl,

  /// The kind of DiagnosticsSink.
  /// Expected value is 'AzureInternalMonitoringPipeline'.
  required final pulumi.Input<String> kind,

  /// Azure Internal monitoring agent configuration.
  final pulumi.Input<String?>? maConfigUrl,

  /// Name of the sink. This value is referenced by DiagnosticsReferenceDescription
  final pulumi.Input<String?>? name,

  /// Azure Internal monitoring pipeline account namespace.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'autoKeyConfigUrl': ?autoKeyConfigUrl,
      'description': ?description,
      'fluentdConfigUrl': ?fluentdConfigUrl,
      'kind': kind,
      'maConfigUrl': ?maConfigUrl,
      'name': ?name,
      'namespace': ?namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      autoKeyConfigUrl: pulumi.decodeOptionalInput(
        map['autoKeyConfigUrl'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fluentdConfigUrl: pulumi.decodeOptionalInput(
        map['fluentdConfigUrl'],
        (value) => value,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      maConfigUrl: pulumi.decodeOptionalInput(
        map['maConfigUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
