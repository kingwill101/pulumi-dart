// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_index_index_statistic_faq_statistic.dart';
import 'get_index_index_statistic_text_document_statistic.dart';

class const GetIndexIndexStatistic({
  /// Block that specifies the number of question and answer topics in the index. Detailed below.
  required final pulumi.Input<List<GetIndexIndexStatisticFaqStatistic>>
  faqStatistics,

  /// Block that specifies the number of text documents indexed. Detailed below.
  required final pulumi.Input<List<GetIndexIndexStatisticTextDocumentStatistic>>
  textDocumentStatistics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'faqStatistics':
          pulumi.Input.mapInputValue<
            List<GetIndexIndexStatisticFaqStatistic>,
            List<Map<String, dynamic>>
          >(
            faqStatistics,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexIndexStatisticFaqStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'textDocumentStatistics':
          pulumi.Input.mapInputValue<
            List<GetIndexIndexStatisticTextDocumentStatistic>,
            List<Map<String, dynamic>>
          >(
            textDocumentStatistics,
            (value) =>
                pulumi.Input.encodeList<
                  GetIndexIndexStatisticTextDocumentStatistic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      faqStatistics: pulumi.decodeInput(
        map['faqStatistics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexIndexStatisticFaqStatistic.fromMap,
        ),
      ),
      textDocumentStatistics: pulumi.decodeInput(
        map['textDocumentStatistics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIndexIndexStatisticTextDocumentStatistic.fromMap,
        ),
      ),
    );
  }
}
