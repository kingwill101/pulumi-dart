import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_transfer_config_args.dart';
import 'get_transfer_config_result.dart';

/// Returns information about a data transfer config.
/// [args] Arguments passed to this invoke. {@macro pulumi_bigquerydatatransfer_v1_get_transfer_config_args_doc}
/// [options] Invoke options controlling this call.
Future<GetTransferConfigResult> getTransferConfig(
  GetTransferConfigArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'google-native:bigquerydatatransfer/v1:getTransferConfig',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetTransferConfigResult.fromMap(result);
}

pulumi.Output<GetTransferConfigResult> getTransferConfigOutput(
  GetTransferConfigArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'google-native:bigquerydatatransfer/v1:getTransferConfig',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetTransferConfigResult.fromMap);
}
