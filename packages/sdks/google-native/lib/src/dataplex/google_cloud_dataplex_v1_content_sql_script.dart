// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_content_sql_script_engine.dart';

/// Configuration for the Sql Script content.
class const GoogleCloudDataplexV1ContentSqlScript({
  /// Query Engine to be used for the Sql Query.
  required final pulumi.Input<GoogleCloudDataplexV1ContentSqlScriptEngine>
  engine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ContentSqlScriptEngine,
            String
          >(engine, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeEnumInput(
        map['engine'],
        GoogleCloudDataplexV1ContentSqlScriptEngine.fromValue,
      ),
    );
  }
}
