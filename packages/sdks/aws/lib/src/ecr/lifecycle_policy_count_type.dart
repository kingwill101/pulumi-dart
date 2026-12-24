import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of count to perform.
enum LifecyclePolicyCountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  imageCountMoreThan("imageCountMoreThan"),
  sinceImagePushed("sinceImagePushed"),
  sinceImagePulled("sinceImagePulled"),
  sinceImageTransitioned("sinceImageTransitioned");

  static LifecyclePolicyCountType fromValue(String value) => switch (value) {
    "imageCountMoreThan" => .imageCountMoreThan,
    "sinceImagePushed" => .sinceImagePushed,
    "sinceImagePulled" => .sinceImagePulled,
    "sinceImageTransitioned" => .sinceImageTransitioned,
    _ => throw ArgumentError('Unknown LifecyclePolicyCountType value: $value'),
  };
}
