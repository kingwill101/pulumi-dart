// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_template_library_config_installation_gkehub_v1beta.dart';

/// The config specifying which default library templates to install.
class const PolicyControllerTemplateLibraryConfigGkehubV1beta({
  /// Configures the manner in which the template library is installed on the cluster.
  final pulumi.Input<
    PolicyControllerTemplateLibraryConfigInstallationGkehubV1beta?
  >?
  installation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installation':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerTemplateLibraryConfigInstallationGkehubV1beta,
            String
          >(installation, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installation: pulumi.decodeEnumOptionalInput(
        map['installation'],
        PolicyControllerTemplateLibraryConfigInstallationGkehubV1beta.fromValue,
      ),
    );
  }
}
