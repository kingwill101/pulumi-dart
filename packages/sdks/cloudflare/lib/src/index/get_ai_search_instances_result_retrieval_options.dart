// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_retrieval_options_boost_by.dart';

class const GetAiSearchInstancesResultRetrievalOptions({
  required final pulumi.Input<
    List<GetAiSearchInstancesResultRetrievalOptionsBoostBy>
  >
  boostBies,

  /// Available values: "and", "or".
  required final pulumi.Input<String> keywordMatchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boostBies':
          pulumi.Input.mapInputValue<
            List<GetAiSearchInstancesResultRetrievalOptionsBoostBy>,
            List<Map<String, dynamic>>
          >(
            boostBies,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiSearchInstancesResultRetrievalOptionsBoostBy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'keywordMatchMode': keywordMatchMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boostBies: pulumi.decodeInput(
        map['boostBies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSearchInstancesResultRetrievalOptionsBoostBy.fromMap,
        ),
      ),
      keywordMatchMode: pulumi.decodeInput(
        map['keywordMatchMode'],
        pulumi.decodeString,
      ),
    );
  }
}
