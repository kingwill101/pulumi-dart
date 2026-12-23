// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AiSearchInstanceSourceParamsD1 {
  /// Read-only SELECT query run against the D1 database. It must return an `id` column that uniquely identifies each row. Columns named `title` and `content` set the document title and body, and up to 5 `meta_*` columns become filterable custom metadata; any other column is indexed as a labelled field. Every sync reads the full result, up to 100,000 rows, with the instance's token, and those reads count against your D1 usage. Leading and trailing whitespace is trimmed before the query is stored.
  final pulumi.Input<String> query;
  /// How each row is rendered into the indexed document: labelled renders the title, the labelled fields, then the content; content*only renders the title and content (labelled fields only when there is no content); key*value renders every column as name: value; json renders every column as a JSON object.
  /// Available values: "labelled", "content*only", "key*value", "json".
  final pulumi.Input<String?>? template;

  /// Creates a new [AiSearchInstanceSourceParamsD1].
  /// [query] Read-only SELECT query run against the D1 database. It must return an `id` column that uniquely identifies each row. Columns named `title` and `content` set the document title and body, and up to 5 `meta_*` columns become filterable custom metadata; any other column is indexed as a labelled field. Every sync reads the full result, up to 100,000 rows, with the instance's token, and those reads count against your D1 usage. Leading and trailing whitespace is trimmed before the query is stored.
  /// [template] How each row is rendered into the indexed document: labelled renders the title, the labelled fields, then the content; content*only renders the title and content (labelled fields only when there is no content); key*value renders every column as name: value; json renders every column as a JSON object.
  const AiSearchInstanceSourceParamsD1({
    required this.query,
    this.template,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'query': query,
      'template': ?template,
    };
  }

  factory AiSearchInstanceSourceParamsD1.fromMap(Map<String, dynamic> map) {
    return AiSearchInstanceSourceParamsD1(
      query: pulumi.Input.fromValue(map['query'] as String),
      template: (() { final guardedValue = map['template']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
