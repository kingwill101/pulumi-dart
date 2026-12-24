// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_ssis_express_custom_setup_component_key_vault_license.dart';

class const IntegrationRuntimeSsisExpressCustomSetupComponent({
  /// A `keyVaultSecretReference` block as defined below.
  final pulumi.Input<
    IntegrationRuntimeSsisExpressCustomSetupComponentKeyVaultLicense?
  >?
  keyVaultLicense,

  /// The license used for the Component.
  final pulumi.Input<String?>? license,

  /// The Component Name installed for the Azure-SSIS Integration Runtime.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultLicense':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeSsisExpressCustomSetupComponentKeyVaultLicense,
            Map<String, dynamic>
          >(keyVaultLicense, (value) => value.toMap()),
      'license': ?license,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultLicense: pulumi.decodeOptionalObjectInput(
        map['keyVaultLicense'],
        IntegrationRuntimeSsisExpressCustomSetupComponentKeyVaultLicense
            .fromMap,
      ),
      license: pulumi.decodeOptionalInput(map['license'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
