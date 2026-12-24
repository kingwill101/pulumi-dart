// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_ingestion_rule.dart';

class const ConfigIngestion({
  /// List of ingestion rules for Data Lineage ingestion.
  /// Structure is documented below.
  required final pulumi.Input<List<ConfigIngestionRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<ConfigIngestionRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigIngestionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ConfigIngestionRule.fromMap),
      ),
    );
  }
}
