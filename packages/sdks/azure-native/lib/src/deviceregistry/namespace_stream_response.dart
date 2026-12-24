// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the stream properties.
class const NamespaceStreamResponse({
  /// Destinations for a stream.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Name of the stream definition.
  required final pulumi.Input<String> name,

  /// Stringified JSON that contains connector-specific configuration for the specific stream.
  final pulumi.Input<String?>? streamConfiguration,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'name': name,
      'streamConfiguration': ?streamConfiguration,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      streamConfiguration: pulumi.decodeOptionalInput(
        map['streamConfiguration'],
        pulumi.decodeString,
      ),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}
