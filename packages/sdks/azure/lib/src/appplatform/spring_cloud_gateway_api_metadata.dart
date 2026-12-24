// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudGatewayApiMetadata({
  /// Detailed description of the APIs available on the Gateway instance.
  final pulumi.Input<String?>? description,

  /// Location of additional documentation for the APIs available on the Gateway instance.
  final pulumi.Input<String?>? documentationUrl,

  /// Base URL that API consumers will use to access APIs on the Gateway instance.
  final pulumi.Input<String?>? serverUrl,

  /// Specifies the title describing the context of the APIs available on the Gateway instance.
  final pulumi.Input<String?>? title,

  /// Specifies the version of APIs available on this Gateway instance.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'documentationUrl': ?documentationUrl,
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
      documentationUrl: pulumi.decodeOptionalInput(
        map['documentationUrl'],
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
