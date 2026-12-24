// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings_jupyter_server_app_settings_code_repository.dart';
import 'domain_default_space_settings_jupyter_server_app_settings_default_resource_spec.dart';

class const DomainDefaultSpaceSettingsJupyterServerAppSettings({
  /// A list of Git repositories that SageMaker AI automatically displays to users for cloning in the JupyterServer application. see `codeRepository` Block below.
  final pulumi.Input<
    List<DomainDefaultSpaceSettingsJupyterServerAppSettingsCodeRepository>?
  >?
  codeRepositories,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block below.
  final pulumi.Input<
    DomainDefaultSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DomainDefaultSpaceSettingsJupyterServerAppSettingsCodeRepository
            >,
            List<Map<String, dynamic>>
          >(
            codeRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultSpaceSettingsJupyterServerAppSettingsCodeRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'lifecycleConfigArns': ?lifecycleConfigArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepositories: pulumi.decodeOptionalInput(
        map['codeRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDefaultSpaceSettingsJupyterServerAppSettingsCodeRepository
              .fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDefaultSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec
            .fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
