// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_resource_provider_feature_registration_resource_provider_feature_registration_args_doc}
/// The set of arguments for ResourceProviderFeatureRegistration.
/// {@endtemplate}
/// {@macro pulumi_core_resource_provider_feature_registration_resource_provider_feature_registration_args_doc}
class const ResourceProviderFeatureRegistrationArgs({
  /// Specifies the name of the feature to register. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Resource Provider name. Changing this forces a new resource to be created.
  required final pulumi.Input<String> providerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'providerName': providerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
    );
  }
}
