import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentSpecificationDataCacheConfig({
  /// Whether the endpoint caches model artifacts and container images.
  required final pulumi.Input<bool> enableCaching,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableCaching': enableCaching};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCaching: pulumi.decodeInput(
        map['enableCaching'],
        pulumi.decodeBool,
      ),
    );
  }
}
