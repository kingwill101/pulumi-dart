import 'package:pulumi/pulumi.dart' as pulumi;

import 'fail_args.dart';
import 'fail_result.dart';

/// [args] Arguments passed to this invoke. {@macro pulumi_index_fail_args_doc}
/// [options] Invoke options controlling this call.
Future<FailResult> fail(FailArgs args, {pulumi.InvokeOptions? options}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'fail_on_create:index:fail',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return FailResult.fromMap(result);
}

pulumi.Output<FailResult> failOutput(
  FailArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'fail_on_create:index:fail',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(FailResult.fromMap);
}
