// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The FHIR service data source for Analytics Connector.
class const AnalyticsConnectorFhirServiceDataSource({
  /// The kind of FHIR Service.
  required final pulumi.Input<dynamic> kind,

  /// Type of data source.
  /// Expected value is 'fhirservice'.
  required final pulumi.Input<String> type,

  /// The URL of FHIR service.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'type': type, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
