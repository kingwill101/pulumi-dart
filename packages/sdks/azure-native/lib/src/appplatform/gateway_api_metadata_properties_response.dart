// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API metadata property for Spring Cloud Gateway
class const GatewayApiMetadataPropertiesResponse({
  /// Detailed description of the APIs available on the Gateway instance (default: `Generated OpenAPI 3 document that describes the API routes configured.`)
  final pulumi.Input<String?>? description,

  /// Location of additional documentation for the APIs available on the Gateway instance
  final pulumi.Input<String?>? documentation,

  /// Base URL that API consumers will use to access APIs on the Gateway instance.
  final pulumi.Input<String?>? serverUrl,

  /// Title describing the context of the APIs available on the Gateway instance (default: `Spring Cloud Gateway for K8S`)
  final pulumi.Input<String?>? title,

  /// Version of APIs available on this Gateway instance (default: `unspecified`).
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'documentation': ?documentation,
      'serverUrl': ?serverUrl,
      'title': ?title,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentation: pulumi.decodeOptionalInput(
        map['documentation'],
        pulumi.decodeString,
      ),
      serverUrl: pulumi.decodeOptionalInput(
        map['serverUrl'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
