// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An API Version Set contains the common configuration for a set of API Versions relating
class const ApiVersionSetContractDetailsResponse({
  /// Description of API Version Set.
  final pulumi.Input<String?>? description,

  /// Identifier for existing API Version Set. Omit this value to create a new Version Set.
  final pulumi.Input<String?>? id,

  /// The display Name of the API Version Set.
  final pulumi.Input<String?>? name,

  /// Name of HTTP header parameter that indicates the API Version if versioningScheme is set to `header`.
  final pulumi.Input<String?>? versionHeaderName,

  /// Name of query parameter that indicates the API Version if versioningScheme is set to `query`.
  final pulumi.Input<String?>? versionQueryName,

  /// An value that determines where the API Version identifier will be located in a HTTP request.
  final pulumi.Input<String?>? versioningScheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'versionHeaderName': ?versionHeaderName,
      'versionQueryName': ?versionQueryName,
      'versioningScheme': ?versioningScheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      versionHeaderName: pulumi.decodeOptionalInput(
        map['versionHeaderName'],
        pulumi.decodeString,
      ),
      versionQueryName: pulumi.decodeOptionalInput(
        map['versionQueryName'],
        pulumi.decodeString,
      ),
      versioningScheme: pulumi.decodeOptionalInput(
        map['versioningScheme'],
        pulumi.decodeString,
      ),
    );
  }
}
