// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_source_params_d1.dart';
import 'get_ai_search_instances_result_source_params_web_crawler.dart';

class const GetAiSearchInstancesResultSourceParams({
  /// D1 source configuration of a d1 instance.
  required final pulumi.Input<GetAiSearchInstancesResultSourceParamsD1> d1,
  required final pulumi.Input<List<String>> excludeItems,
  required final pulumi.Input<List<String>> includeItems,
  required final pulumi.Input<String> prefix,
  required final pulumi.Input<String> r2Jurisdiction,
  required final pulumi.Input<GetAiSearchInstancesResultSourceParamsWebCrawler>
  webCrawler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'd1':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultSourceParamsD1,
            Map<String, dynamic>
          >(d1, (value) => value.toMap()),
      'excludeItems': excludeItems,
      'includeItems': includeItems,
      'prefix': prefix,
      'r2Jurisdiction': r2Jurisdiction,
      'webCrawler':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultSourceParamsWebCrawler,
            Map<String, dynamic>
          >(webCrawler, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      d1: pulumi.decodeObjectInput(
        map['d1'],
        GetAiSearchInstancesResultSourceParamsD1.fromMap,
      ),
      excludeItems: pulumi.decodeInput(
        map['excludeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeItems: pulumi.decodeInput(
        map['includeItems'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      r2Jurisdiction: pulumi.decodeInput(
        map['r2Jurisdiction'],
        pulumi.decodeString,
      ),
      webCrawler: pulumi.decodeObjectInput(
        map['webCrawler'],
        GetAiSearchInstancesResultSourceParamsWebCrawler.fromMap,
      ),
    );
  }
}
