// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OtelEnrichmentExcludeFilter({
  /// Names of the metrics to select within the namespace, up to 100. Omit to match every metric in the namespace.
  final pulumi.Input<List<String>?>? metricNames,

  /// Namespace of the metrics to select. Must be 1-255 characters and must not begin with a colon.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricNames': ?metricNames,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricNames: pulumi.decodeOptionalInput(
        map['metricNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
