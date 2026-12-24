// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainIndexField({
  /// The analysis scheme you want to use for a `text` field. The analysis scheme specifies the language-specific text processing options that are used during indexing.
  final pulumi.Input<String?>? analysisScheme,

  /// The default value for the field. This value is used when no value is specified for the field in the document data.
  final pulumi.Input<String?>? defaultValue,

  /// You can get facet information by enabling this.
  final pulumi.Input<bool?>? facet,

  /// You can highlight information.
  final pulumi.Input<bool?>? highlight,

  /// A unique name for the field. Field names must begin with a letter and be at least 1 and no more than 64 characters long. The allowed characters are: `a`-`z` (lower-case letters), `0`-`9`, and `_` (underscore). The name `score` is reserved and cannot be used as a field name.
  required final pulumi.Input<String> name,

  /// You can enable returning the value of all searchable fields.
  final pulumi.Input<bool?>? return_,

  /// You can set whether this index should be searchable or not.
  final pulumi.Input<bool?>? search,

  /// You can enable the property to be sortable.
  final pulumi.Input<bool?>? sort,

  /// A comma-separated list of source fields to map to the field. Specifying a source field copies data from one field to another, enabling you to use the same source data in different ways by configuring different options for the fields.
  final pulumi.Input<String?>? sourceFields,

  /// Field type. Valid values: `date`, `date-array`, `double`, `double-array`, `int`, `int-array`, `latlon`, `literal`, `literal-array`, `text`, `text-array`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisScheme': ?analysisScheme,
      'defaultValue': ?defaultValue,
      'facet': ?facet,
      'highlight': ?highlight,
      'name': name,
      'return': ?return_,
      'search': ?search,
      'sort': ?sort,
      'sourceFields': ?sourceFields,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisScheme: pulumi.decodeOptionalInput(
        map['analysisScheme'],
        pulumi.decodeString,
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      facet: pulumi.decodeOptionalInput(map['facet'], pulumi.decodeBool),
      highlight: pulumi.decodeOptionalInput(
        map['highlight'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      return_: pulumi.decodeOptionalInput(map['return'], pulumi.decodeBool),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeBool),
      sort: pulumi.decodeOptionalInput(map['sort'], pulumi.decodeBool),
      sourceFields: pulumi.decodeOptionalInput(
        map['sourceFields'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
