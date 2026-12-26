import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_file_args.dart';
import 'get_file_result.dart';

/// Generates an archive from content, a file, or directory of files. The archive is built during the pulumi preview, so you must persist the archive through to the pulumi up. See the `archive.File` resource for an alternative if you cannot persist the file, such as in a multi-phase CI or build server context.
/// [args] Arguments passed to this invoke. {@macro pulumi_index_get_file_get_file_args_doc}
/// [options] Invoke options controlling this call.
Future<GetFileResult> getFile(
  GetFileArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'archive:index/getFile:getFile',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetFileResult.fromMap(result);
}

pulumi.Output<GetFileResult> getFileOutput(
  GetFileArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'archive:index/getFile:getFile',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetFileResult.fromMap);
}
