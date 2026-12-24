// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SearchResourceCount({
  /// Indicates whether the TotalResources value represents an exhaustive count of search results. If True, it indicates that the search was exhaustive. Every resource that matches the query was counted. If False, then the search reached the limit of 1,000 matching results, and stopped counting.
  required final pulumi.Input<bool> complete,

  /// Number of resources that match the search query. This value can't exceed 1,000. If there are more than 1,000 resources that match the query, then only 1,000 are counted and the Complete field is set to false. We recommend that you refine your query to return a smaller number of results.
  required final pulumi.Input<int> totalResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complete': complete,
      'totalResources': totalResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complete: pulumi.decodeInput(map['complete'], pulumi.decodeBool),
      totalResources: pulumi.decodeInput(
        map['totalResources'],
        pulumi.decodeInt,
      ),
    );
  }
}
