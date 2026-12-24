// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcs_source_response_translate_v3beta1.dart';

/// Input configuration for glossaries.
class const GlossaryInputConfigResponseTranslateV3beta1({
  /// Google Cloud Storage location of glossary data. File format is determined based on the filename extension. API returns [google.rpc.Code.INVALID_ARGUMENT] for unsupported URI-s and file formats. Wildcards are not allowed. This must be a single file in one of the following formats: For unidirectional glossaries: - TSV/CSV (`.tsv`/`.csv`): 2 column file, tab- or comma-separated. The first column is source text. The second column is target text. The file must not contain headers. That is, the first row is data, not column names. - TMX (`.tmx`): TMX file with parallel data defining source/target term pairs. For equivalent term sets glossaries: - CSV (`.csv`): Multi-column CSV file defining equivalent glossary terms in multiple languages. See documentation for more information - [glossaries](https://cloud.google.com/translate/docs/advanced/glossary).
  required final pulumi.Input<GcsSourceResponseTranslateV3beta1> gcsSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcsSource':
          pulumi.Input.mapInputValue<
            GcsSourceResponseTranslateV3beta1,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GcsSourceResponseTranslateV3beta1.fromMap,
      ),
    );
  }
}
