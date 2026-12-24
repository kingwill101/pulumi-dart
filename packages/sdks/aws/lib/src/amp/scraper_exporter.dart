// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scraper_exporter_opensearch.dart';

class const ScraperExporter({
  /// Configuration block for an OpenSearch exporter. See `opensearch` Block for details.
  required final pulumi.Input<ScraperExporterOpensearch> opensearch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opensearch':
          pulumi.Input.mapInputValue<
            ScraperExporterOpensearch,
            Map<String, dynamic>
          >(opensearch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opensearch: pulumi.decodeObjectInput(
        map['opensearch'],
        ScraperExporterOpensearch.fromMap,
      ),
    );
  }
}
