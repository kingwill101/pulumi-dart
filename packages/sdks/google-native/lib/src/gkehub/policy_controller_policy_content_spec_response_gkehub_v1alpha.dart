// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_template_library_config_response_gkehub_v1alpha.dart';

/// PolicyContentSpec defines the user's desired content configuration on the cluster.
class const PolicyControllerPolicyContentSpecResponseGkehubV1alpha({
  /// map of bundle name to BundleInstallSpec. The bundle name maps to the `bundleName` key in the `policycontroller.gke.io/constraintData` annotation on a constraint.
  required final pulumi.Input<Map<String, String>> bundles,

  /// Configures the installation of the Template Library.
  required final pulumi.Input<
    PolicyControllerTemplateLibraryConfigResponseGkehubV1alpha
  >
  templateLibrary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundles': bundles,
      'templateLibrary':
          pulumi.Input.mapInputValue<
            PolicyControllerTemplateLibraryConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(templateLibrary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundles: pulumi.decodeInput(
        map['bundles'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateLibrary: pulumi.decodeObjectInput(
        map['templateLibrary'],
        PolicyControllerTemplateLibraryConfigResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
