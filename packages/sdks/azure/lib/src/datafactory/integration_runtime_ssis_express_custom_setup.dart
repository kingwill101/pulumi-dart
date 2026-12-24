// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_runtime_ssis_express_custom_setup_command_key.dart';
import 'integration_runtime_ssis_express_custom_setup_component.dart';

class const IntegrationRuntimeSsisExpressCustomSetup({
  /// One or more `commandKey` blocks as defined below.
  final pulumi.Input<List<IntegrationRuntimeSsisExpressCustomSetupCommandKey>?>?
  commandKeys,

  /// One or more `component` blocks as defined below.
  final pulumi.Input<List<IntegrationRuntimeSsisExpressCustomSetupComponent>?>?
  components,

  /// The Environment Variables for the Azure-SSIS Integration Runtime.
  final pulumi.Input<Map<String, String>?>? environment,

  /// The version of Azure Powershell installed for the Azure-SSIS Integration Runtime.
  ///
  /// &gt; **Note:** At least one of `env`, `powershellVersion`, `component` and `commandKey` should be specified.
  final pulumi.Input<String?>? powershellVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntegrationRuntimeSsisExpressCustomSetupCommandKey>,
            List<Map<String, dynamic>>
          >(
            commandKeys,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationRuntimeSsisExpressCustomSetupCommandKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntegrationRuntimeSsisExpressCustomSetupComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationRuntimeSsisExpressCustomSetupComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': ?environment,
      'powershellVersion': ?powershellVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandKeys: pulumi.decodeOptionalInput(
        map['commandKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeSsisExpressCustomSetupCommandKey.fromMap,
        ),
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationRuntimeSsisExpressCustomSetupComponent.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      powershellVersion: pulumi.decodeOptionalInput(
        map['powershellVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
