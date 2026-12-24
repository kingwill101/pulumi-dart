import 'package:pulumi/pulumi.dart' as pulumi;

/// The feature rules.
class const ResourceProviderEndpointFeaturesRule({
  /// The required feature policy.
  required final pulumi.Input<dynamic> requiredFeaturesPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'requiredFeaturesPolicy': requiredFeaturesPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requiredFeaturesPolicy: pulumi.decodeInput(
        map['requiredFeaturesPolicy'],
        (value) => value,
      ),
    );
  }
}
