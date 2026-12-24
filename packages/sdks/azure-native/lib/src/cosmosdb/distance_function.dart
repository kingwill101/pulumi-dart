import 'package:pulumi/pulumi.dart' as pulumi;

/// The distance function to use for distance calculation in between vectors.
enum DistanceFunction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEuclidean("euclidean"),
  valueCosine("cosine"),
  valueDotproduct("dotproduct");

  static DistanceFunction fromValue(String value) => switch (value) {
    "euclidean" => .valueEuclidean,
    "cosine" => .valueCosine,
    "dotproduct" => .valueDotproduct,
    _ => throw ArgumentError('Unknown DistanceFunction value: $value'),
  };
}
