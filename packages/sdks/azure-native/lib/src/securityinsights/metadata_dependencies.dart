// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dependencies for the content item, what other content items it requires to work.  Can describe more complex dependencies using a recursive/nested structure. For a single dependency an id/kind/version can be supplied or operator/criteria for complex dependencies.
class const MetadataDependencies({
  /// Id of the content item we depend on
  final pulumi.Input<String?>? contentId,

  /// This is the list of dependencies we must fulfill, according to the AND/OR operator
  final pulumi.Input<List<MetadataDependencies>?>? criteria,

  /// Type of the content item we depend on
  final pulumi.Input<dynamic>? kind,

  /// Name of the content item
  final pulumi.Input<String?>? name,

  /// Operator used for list of dependencies in criteria array.
  final pulumi.Input<dynamic>? operator,

  /// Version of the the content item we depend on.  Can be blank, * or missing to indicate any version fulfills the dependency.  If version does not match our defined numeric format then an exact match is required.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentId': ?contentId,
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetadataDependencies>,
            List<Map<String, dynamic>>
          >(
            criteria,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataDependencies,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'name': ?name,
      'operator': ?operator,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentId: pulumi.decodeOptionalInput(
        map['contentId'],
        pulumi.decodeString,
      ),
      criteria: pulumi.decodeOptionalInput(
        map['criteria'],
        (value) => pulumi.decodeObjectList(value, MetadataDependencies.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operator: pulumi.decodeOptionalInput(map['operator'], (value) => value),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
