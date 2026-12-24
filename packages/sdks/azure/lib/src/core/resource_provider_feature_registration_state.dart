// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ResourceProviderFeatureRegistration resources.
class const ResourceProviderFeatureRegistrationState({
  /// Specifies the name of the feature to register. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Resource Provider name. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'providerName': ?providerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
