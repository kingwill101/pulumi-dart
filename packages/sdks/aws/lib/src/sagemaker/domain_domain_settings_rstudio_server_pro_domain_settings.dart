// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_domain_settings_rstudio_server_pro_domain_settings_default_resource_spec.dart';

class const DomainDomainSettingsRStudioServerProDomainSettings({
  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block above.
  final pulumi.Input<
    DomainDomainSettingsRStudioServerProDomainSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,

  /// The ARN of the execution role for the RStudioServerPro Domain-level app.
  required final pulumi.Input<String> domainExecutionRoleArn,

  /// A URL pointing to an RStudio Connect server.
  final pulumi.Input<String?>? rStudioConnectUrl,

  /// A URL pointing to an RStudio Package Manager server.
  final pulumi.Input<String?>? rStudioPackageManagerUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettingsRStudioServerProDomainSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'domainExecutionRoleArn': domainExecutionRoleArn,
      'rStudioConnectUrl': ?rStudioConnectUrl,
      'rStudioPackageManagerUrl': ?rStudioPackageManagerUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDomainSettingsRStudioServerProDomainSettingsDefaultResourceSpec
            .fromMap,
      ),
      domainExecutionRoleArn: pulumi.decodeInput(
        map['domainExecutionRoleArn'],
        pulumi.decodeString,
      ),
      rStudioConnectUrl: pulumi.decodeOptionalInput(
        map['rStudioConnectUrl'],
        pulumi.decodeString,
      ),
      rStudioPackageManagerUrl: pulumi.decodeOptionalInput(
        map['rStudioPackageManagerUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
