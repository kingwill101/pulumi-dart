// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_index_statistic_faq_statistic.dart';
import 'index_index_statistic_text_document_statistic.dart';

class const IndexIndexStatistic({
  /// Block that specifies the number of question and answer topics in the index. Detailed below.
  final pulumi.Input<List<IndexIndexStatisticFaqStatistic>?>? faqStatistics,

  /// Block that specifies the number of text documents indexed. Detailed below.
  final pulumi.Input<List<IndexIndexStatisticTextDocumentStatistic>?>?
  textDocumentStatistics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'faqStatistics':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexIndexStatisticFaqStatistic>,
            List<Map<String, dynamic>>
          >(
            faqStatistics,
            (value) =>
                pulumi.Input.encodeList<
                  IndexIndexStatisticFaqStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textDocumentStatistics':
          ?pulumi.Input.mapOptionalInputValue<
            List<IndexIndexStatisticTextDocumentStatistic>,
            List<Map<String, dynamic>>
          >(
            textDocumentStatistics,
            (value) =>
                pulumi.Input.encodeList<
                  IndexIndexStatisticTextDocumentStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      faqStatistics: pulumi.decodeOptionalInput(
        map['faqStatistics'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexIndexStatisticFaqStatistic.fromMap,
        ),
      ),
      textDocumentStatistics: pulumi.decodeOptionalInput(
        map['textDocumentStatistics'],
        (value) => pulumi.decodeObjectList(
          value,
          IndexIndexStatisticTextDocumentStatistic.fromMap,
        ),
      ),
    );
  }
}
