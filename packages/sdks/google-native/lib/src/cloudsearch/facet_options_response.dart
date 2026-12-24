// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integer_faceting_options_response.dart';

/// Specifies operators to return facet results for. There will be one FacetResult for every source_name/object_type/operator_name combination.
class const FacetOptionsResponse({
  /// If set, describes integer faceting options for the given integer property. The corresponding integer property in the schema should be marked isFacetable. The number of buckets returned would be minimum of this and num_facet_buckets.
  required final pulumi.Input<IntegerFacetingOptionsResponse>
  integerFacetingOptions,

  /// Maximum number of facet buckets that should be returned for this facet. Defaults to 10. Maximum value is 100.
  required final pulumi.Input<int> numFacetBuckets,

  /// If object_type is set, only those objects of that type will be used to compute facets. If empty, then all objects will be used to compute facets.
  required final pulumi.Input<String> objectType,

  /// The name of the operator chosen for faceting. @see cloudsearch.SchemaPropertyOptions
  required final pulumi.Input<String> operatorName,

  /// Source name to facet on. Format: datasources/{source_id} If empty, all data sources will be used.
  required final pulumi.Input<String> sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integerFacetingOptions':
          pulumi.Input.mapInputValue<
            IntegerFacetingOptionsResponse,
            Map<String, dynamic>
          >(integerFacetingOptions, (value) => value.toMap()),
      'numFacetBuckets': numFacetBuckets,
      'objectType': objectType,
      'operatorName': operatorName,
      'sourceName': sourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integerFacetingOptions: pulumi.decodeObjectInput(
        map['integerFacetingOptions'],
        IntegerFacetingOptionsResponse.fromMap,
      ),
      numFacetBuckets: pulumi.decodeInput(
        map['numFacetBuckets'],
        pulumi.decodeInt,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      operatorName: pulumi.decodeInput(
        map['operatorName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
    );
  }
}
