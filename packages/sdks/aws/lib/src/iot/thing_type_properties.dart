// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThingTypeProperties({
  /// The description of the thing type.
  final pulumi.Input<String?>? description,

  /// A list of searchable thing attribute names.
  final pulumi.Input<List<String>?>? searchableAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'searchableAttributes': ?searchableAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      searchableAttributes: pulumi.decodeOptionalInput(
        map['searchableAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
