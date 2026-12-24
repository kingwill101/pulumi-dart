import 'package:pulumi/pulumi.dart' as pulumi;

/// The private resource provider configuration.
class const ProviderRegistrationPropertiesPrivateResourceProviderConfigurationResponse({
  /// The allowed subscriptions.
  final pulumi.Input<List<String>?>? allowedSubscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedSubscriptions': ?allowedSubscriptions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSubscriptions: pulumi.decodeOptionalInput(
        map['allowedSubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
