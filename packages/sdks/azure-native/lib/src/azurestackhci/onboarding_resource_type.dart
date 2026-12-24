import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the onboarding resource to support polymorphic resource.
enum OnboardingResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hybridComputeMachine("HybridComputeMachine");

  static OnboardingResourceType fromValue(String value) => switch (value) {
    "HybridComputeMachine" => .hybridComputeMachine,
    _ => throw ArgumentError('Unknown OnboardingResourceType value: $value'),
  };
}
