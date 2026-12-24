// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class SubscriptionFeatureRegistrationProperties {
  /// The feature description.
  final pulumi.Input<String?>? description;

  /// Key-value pairs for meta data.
  final pulumi.Input<Map<String, String>?>? metadata;

  /// Indicates whether feature should be displayed in Portal.
  final pulumi.Input<bool?>? shouldFeatureDisplayInPortal;

  /// The state.
  final pulumi.Input<dynamic>? state;

  /// Creates a new [SubscriptionFeatureRegistrationProperties].
  /// [description] The feature description.
  /// [metadata] Key-value pairs for meta data.
  /// [shouldFeatureDisplayInPortal] Indicates whether feature should be displayed in Portal.
  /// [state] The state.
  new({
    this.description,
    this.metadata,
    pulumi.Input<bool?>? shouldFeatureDisplayInPortal,
    this.state,
  }) : shouldFeatureDisplayInPortal =
           shouldFeatureDisplayInPortal ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'metadata': ?metadata,
      'shouldFeatureDisplayInPortal': ?shouldFeatureDisplayInPortal,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shouldFeatureDisplayInPortal: pulumi.decodeOptionalInput(
        map['shouldFeatureDisplayInPortal'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
